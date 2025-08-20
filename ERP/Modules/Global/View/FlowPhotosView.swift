//
//  FlowPhotosView.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit
import ZLPhotoBrowser
import JXPhotoBrowser
import Kingfisher

struct FlowPhotosConfig {
    var totalWidth: CGFloat = ScreenHelper.minLength-28
    var itemSpace: CGFloat = 12
    var totalColumn: Int = 3
    // 0表示多行
    var numberOfRow: Int = 0
    
    var itemWH: CGFloat {
        return floor((totalWidth-(totalColumn-1).cgFloat*itemSpace)/totalColumn.cgFloat)
    }
}

class FlowPhotosView: UIView {
    
    var dataList: [GoodsImageModel] = [] {
        didSet {
            reloadData()
        }
    }
    
    var updateTotalHeightBlock: ((_ height: CGFloat) -> ())?
    
    private var config: FlowPhotosConfig
    
    private var itemWH: CGFloat
    
    lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        if config.numberOfRow == 0 {
            flowLayout.scrollDirection = .vertical
        } else {
            flowLayout.scrollDirection = .horizontal
        }
        flowLayout.itemSize = CGSize(width: itemWH, height: itemWH)
        flowLayout.minimumLineSpacing = config.itemSpace
        flowLayout.minimumInteritemSpacing = config.itemSpace
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.isScrollEnabled = config.numberOfRow > 0
        collectionView.rd.register(reusableCell: FlowPhotosViewCell.self)
        
        return collectionView
    }()
    
    init(config: FlowPhotosConfig) {
        self.config = config
        self.itemWH = config.itemWH
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    deinit {
        DDLogDebug("")
    }

}

private extension FlowPhotosView {
    
    func setupUI() {
        addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.equalTo(2)
        }
    }
    
    func reloadData() {
        collectionView.reloadData()
        // 尝试更新高度约束
        var row = config.numberOfRow
        if row == 0 {
            row = (dataList.count + config.totalColumn - 1) / config.totalColumn
        }
        var totalHeight: CGFloat = 2
        if row > 0 {
            totalHeight = row.cgFloat * itemWH + (row - 1).cgFloat * config.itemSpace
        }
        if let heightConstraint = collectionView.mk.heightConstraint {
            heightConstraint.constant = totalHeight
        }
        updateTotalHeightBlock?(totalHeight)
    }
    
    func handleClick(_ index: Int) {
        let model = dataList[index]
        guard !model.isVideo else {
            ImageHelper.previewVideo(model.videoUrl)
            return
        }
        let imageList = dataList.filter({ !$0.isVideo })
        let imageIndex = min(index, imageList.count-1)
        previewImage(imageList, index: imageIndex, zoomIndex: index)
    }
    
    func previewImage(_ modelList: [GoodsImageModel], index: Int, zoomIndex: Int = -1) {
        let browser = JXPhotoBrowser()
        browser.numberOfItems = {
            return modelList.count
        }
        browser.reloadCellAtIndex = { context in
            let model = modelList[context.index]
            let browserCell = context.cell as? JXPhotoBrowserImageCell
            
            let path = IndexPath(item: index, section: 0)
            let cell = self.collectionView.cellForItem(at: path) as? FlowPhotosViewCell
            let placeholder = cell?.imageView.image
            
            browserCell?.imageView.kf.setImage(with: model.imageUrl.toUrl, placeholder: placeholder)
            /// 长按
            browserCell?.longPressedAction = {[weak browserCell] (_, _) in
                ERPAlertController.showOptionsSheet(title: nil, optionList: ["保存"]) { index in
                    guard let image = browserCell?.imageView.image else { return }
                    ImageHelper.saveImage(image)
                }
            }
        }
        browser.transitionAnimator = JXPhotoBrowserZoomAnimator(previousView: { index -> UIView? in
            var path = IndexPath(item: index, section: 0)
            if zoomIndex >= 0  {
                path = IndexPath(item: zoomIndex, section: 0)
            }
            let cell = self.collectionView.cellForItem(at: path) as? FlowPhotosViewCell
            return cell?.imageView
        })
        browser.pageIndicator = JXPhotoBrowserDefaultPageIndicator()
        browser.pageIndex = index
        browser.show()
        
        /// 添加骚气的保存按钮
        let savaButton = UIButton()
        savaButton.setImage(UIImage(named: "common_image_save"), for: .normal)
        savaButton.imageView?.contentMode = .scaleAspectFill
        browser.view.addSubview(savaButton)
        savaButton.snp.makeConstraints { make in
            make.right.equalTo(0)
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin)
            make.size.equalTo(CGSize(width: 64, height: 64))
        }
        savaButton.rx.tap.subscribe(onNext: {[weak browser] _ in
            guard let browser else { return }
            ImageHelper.saveImageUrl(modelList[browser.pageIndex].imageUrl)
        }).disposed(by: rx.disposeBag)
        
    }
}

extension FlowPhotosView: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: FlowPhotosViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        handleClick(indexPath.item)
    }
}



fileprivate class FlowPhotosViewCell: UICollectionViewCell, Reusable {
    
    var model: GoodsImageModel? {
        didSet {
            guard let model else { return }
            imageView.kf.setImage(with: model.imageUrl.erp.samelImageUrl.toUrl)
            videoIconView.isHidden = !model.isVideo
        }
    }
    
    fileprivate lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.backgroundColor = .mainBackground
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    private lazy var videoIconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "flow_cover_type_video"))
        view.contentMode = .scaleAspectFit
        view.isHidden = true
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true
        contentView.addSubview(imageView)
        contentView.addSubview(videoIconView)
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        videoIconView.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }

    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
}
