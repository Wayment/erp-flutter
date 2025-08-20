//
//  ImportImageView.swift
//  ERP
//
//  Created by wyman on 2025/3/26.
//

import UIKit
import MarkhorKit

class ImportImageView: UIView {
    
    var maxImageCount: Int = 9
    
    var updateHeightBlock: (() -> ())?
    
    static let itemWH: CGFloat = floor((ScreenHelper.minLength-28)/4.0)
    
    /// 返回主图（第一张）
    var coverUrl: String? {
        return sourceList.first?.urlString
    }
    /// 返回其余图片（除了第一张）
    var imageUrl: [String] {
        let imageList = sourceList.filter({ $0.sourceType == .image }).suffix(from: 1)
        return imageList.compactMap({ $0.urlString })
    }
    
    var sourceList: [ImportImageModel] = [ImportImageModel(sourceType: .add)]
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: Self.itemWH, height: Self.itemWH)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical =  true
        collectionView.rd.register(reusableCell: ImportImageViewCell.self)
        collectionView.rd.register(reusableCell: ImportImageAddViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 14, bottom: 0, right: 14)

        return collectionView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        
        let longPress = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        collectionView.addGestureRecognizer(longPress)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func resetSources(_ sources: [ImportImageModel]) {
        sourceList.removeAll()
        sourceList.append(contentsOf: sources)
        if sourceList.count < maxImageCount {
            sourceList.append(ImportImageModel(sourceType: .add))
        }
        collectionView.reloadData()
        updateHeight()
    }
    
    func updateHeight() {
        let row = ((sourceList.count-1) / 4 + 1)
        let height = row.cgFloat * Self.itemWH
        collectionView.snp.updateConstraints { make in
            make.height.equalTo(height)
        }
        updateHeightBlock?()
    }
    
    @objc func handleLongPress(_ gesture: UILongPressGestureRecognizer) {
        let location = gesture.location(in: collectionView)
        guard let indexPath = collectionView.indexPathForItem(at: location) else { return }
        
        let lastIndex = sourceList.count - 1
        
        switch gesture.state {
        case .began:
            guard indexPath.item < lastIndex else { return }
            collectionView.beginInteractiveMovementForItem(at: indexPath)
        case .changed:
            // 限制拖动到最后一个或后面
            if let targetIndexPath = collectionView.indexPathForItem(at: location), targetIndexPath.item >= lastIndex {
                // 自动取消拖动
                collectionView.cancelInteractiveMovement()
            } else {
                collectionView.updateInteractiveMovementTargetPosition(location)
            }
        case .ended:
            collectionView.endInteractiveMovement()
        default:
            collectionView.cancelInteractiveMovement()
        }
    }

}

private extension ImportImageView {
    func setupUI() {
        addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.height.equalTo(Self.itemWH)
            make.edges.equalToSuperview()
        }
    }
    
    func handleDelete(_ indexPath: IndexPath) {
        sourceList.remove(at: indexPath.item)
        collectionView.reloadData()
        updateHeight()
    }
    
    func showImagePicker() {
        let maxSelecteCount = maxImageCount - sourceList.filter({ $0.sourceType == .image }).count
        guard maxSelecteCount > 0 else {
            ToastManager.showText("最多选择\(maxImageCount)张图片")
            return
        }
        PhotoPickerManager.shared.openPickerAsset(maxCount: maxSelecteCount,
                                                  isVideo: false,
                                                  allowSelectOriginal: true) {[weak self] assets in
            self?.addImages(assets.map({ $0.0 }))
        }
    }
    
    func addImages(_ images: [UIImage]) {
        ToastManager.showLoading()
        APIUploader.multiImageUpload(images).subscribe {[weak self] urlList in
            ToastManager.hideLoading()
            self?.addSources(urlList.map({ ImportImageModel(sourceType: .image, urlString: $0) }))
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func addUrls(_ urlList: [String]) {
        addSources(urlList.map({ ImportImageModel(sourceType: .image, urlString: $0) }))
    }
    

    func addSources(_ sources: [ImportImageModel]) {
        sourceList.insert(contentsOf: sources, at: sourceList.count-1)
        if sourceList.count > maxImageCount {
            sourceList.removeLast()
        }
        collectionView.reloadData()
        updateHeight()
    }
    
}

extension ImportImageView: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sourceList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let model = sourceList[indexPath.item]
        switch model.sourceType {
        case .add:
            let cell: ImportImageAddViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = model
            cell.isFirst = indexPath.item == 0
            return cell
        case .image:
            let cell: ImportImageViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = model
            cell.isFirst = indexPath.item == 0
            cell.deleteBlock = {[weak self] in
                self?.handleDelete(indexPath)
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = sourceList[indexPath.item]
        switch model.sourceType {
        case .add:
            showImagePicker()
        case .image:
             let urlList = sourceList.filter({ $0.sourceType == .image }).compactMap({ $0.urlString })
            ImageHelper.previewImage(urlList, index: indexPath.item)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, moveItemAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
        
        let lastIndex = sourceList.count - 1
        // 防止目标是最后一个（安全处理，双保险）
        if destinationIndexPath.item >= lastIndex {
            collectionView.reloadData()
            return
        }
        
        let item = sourceList.remove(at: sourceIndexPath.item)
        sourceList.insert(item, at: destinationIndexPath.item)
        
        MKMainAsync(after: 0.25) {
            self.collectionView.reloadData()
        }
    }
}

