//
//  GoodsDetailInfoPhotoViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit


class GoodsDetailInfoPhotoViewCell: UICollectionViewCell, Reusable {
    
    private var cacheHeight: CGFloat = 0

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            photoView.dataList = model.erpProductImageList
        }
    }
    
    var updatePhotoHeightBlock: ((_ height: CGFloat) -> ())?
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18, text: "商品图片")
        return label
    }()
    
    private lazy var downloadButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("一键下载", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "detail_tools_photo_download"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 2)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: 0, bottom: -8, right: 0)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.askDownload()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var photoView: FlowPhotosView = {
        var config = FlowPhotosConfig()
        config.totalWidth = ScreenHelper.minLength-40
        config.totalColumn = 4
        let view = FlowPhotosView(config: config)
        view.updateTotalHeightBlock = {[weak self] height in
            self?.updateHeight(height)
        }
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    func updateHeight(_ photoHeight: CGFloat) {
        let totalHeight = 64+photoHeight+12
        guard ceil(totalHeight - cacheHeight) > 5 else { return }
        cacheHeight = totalHeight
        updatePhotoHeightBlock?(totalHeight)
    }

}

private extension GoodsDetailInfoPhotoViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(downloadButton)
        contentView.addSubview(photoView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(11)
            make.left.equalTo(20)
        }
        downloadButton.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-20)
        }
        photoView.snp.makeConstraints { make in
            make.top.equalTo(64)
            make.left.right.equalToSuperview().inset(20)
        }
        contentView.mk.setTopLine(color: .lineae, top: 44)
    }
    
    func askDownload() {
        ERPAlertController.showConfirm(title: "是否确定下载所有商品图片", confirmHandler:  { _ in
            self.handelDownlaod()
        })
    }
    
    func handelDownlaod() {
        guard let dataList = model?.erpProductImageList.filter({ !$0.isVideo }), dataList.count > 0 else {
            return
        }
        ImageHelper.saveImages(dataList.map({ $0.imageUrl }))
    }
    
}
