//
//  SelectPhotoView.swift
//  VillageModule
//
//  Created by Wyman on 2024/4/7.
//

import UIKit
import MarkhorKit
import Kingfisher
import Photos
import RxSwift

class SelectPhotoView: UIView {
    
    var isReadOnly: Bool = false
    
    var updateContentHeightBlock: (() -> ())?
    
    var maxImageCount: Int = 9

    var selectedTotalCount: Int {
        return sourceList.filter({ $0.sourceType == .image }).count
    }
    
    var selectedImageUrlList: [String] {
        return sourceList.filter({ $0.sourceType == .image }).compactMap({ $0.urlString })
    }
    
    ///
    var itemSpace: CGFloat = 12 {
        didSet {
            updateContentHeight()
        }
    }
    var itemWH: CGFloat = 90.scale {
        didSet {
            updateContentHeight()
        }
    }

    private var sourceList: [SelectPhotoModel] = []


    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: SelectPhotoViewCell.self)
        collectionView.rd.register(reusableCell: SelectPhotoAddViewCell.self)

        return collectionView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        resetSource()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    deinit {
        DDLogDebug("SelectPhotoView--deinit")
    }
    
    func resetSource() {
        sourceList = [SelectPhotoModel(sourceType: .addImage)]
        updateContentHeight()
        collectionView.reloadData()
    }
    
    func addImages(_ images: [UIImage]) {
//        addSources(images.map({ SelectPhotoModel(sourceType: .image, image: $0) }))
        ToastManager.showLoading()
        APIUploader.multiImageUpload(images).subscribe { urlList in
            ToastManager.hideLoading()
            self.addSources(urlList.map({ SelectPhotoModel(sourceType: .image, urlString: $0) }))
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func addUrls(_ urlList: [String]) {
        addSources(urlList.map({ SelectPhotoModel(sourceType: .image, urlString: $0) }))
    }
    

    func addSources(_ sources: [SelectPhotoModel]) {
        sourceList.insert(contentsOf: sources, at: 0)
        if sourceList.count > maxImageCount {
            sourceList.removeLast()
        }
        updateContentHeight()
        collectionView.reloadData()
    }
    
    func handleDeleteSource(_ source: SelectPhotoModel, indexPath: IndexPath) {
        sourceList.remove(at: indexPath.item)
        if !sourceList.contains(where: { $0.sourceType == .addImage }) {
            sourceList.append(SelectPhotoModel(sourceType: .addImage))
        }
        updateContentHeight()
        collectionView.reloadData()
    }
    
    func showImagePicker() {
        let maxSelecteCount = maxImageCount - sourceList.filter({ $0.sourceType == .image }).count
        guard maxSelecteCount > 0 else {
            ToastManager.showText("最多选择\(maxImageCount)张图片")
            return
        }
        PhotoPickerManager.shared.openPickerAsset(maxCount: maxSelecteCount, 
                                                  isVideo: false) {[weak self] assets in
            self?.addImages(assets.map({ $0.0 }))
        }
    }

}

private extension SelectPhotoView {
    func setupUI() {
        backgroundColor = .clear
        addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.equalTo(itemWH)
        }
    }
    
    func updateContentHeight() {
        let col = ceil((sourceList.count).double / 3.0)
        var totalHeight: CGFloat = col*itemWH
        if col > 1 {
            totalHeight += (col-1)*itemSpace
        }
        collectionView.snp.updateConstraints { make in
            make.height.equalTo(totalHeight)
        }
        updateContentHeightBlock?()
    }
    
}

extension SelectPhotoView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sourceList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let model = sourceList[indexPath.item]
        if model.sourceType == .addImage {
            let cell: SelectPhotoAddViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.addType = model.sourceType
            cell.isHidden = isReadOnly
            return cell
        } else {
            let cell: SelectPhotoViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.isReadOnly = isReadOnly
            cell.model = model
            cell.deleteImageBlock = {[weak self] model in
                self?.handleDeleteSource(model, indexPath: indexPath)
            }
            return cell
        }

    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = sourceList[indexPath.row]
        switch model.sourceType {
        case .addImage:
            showImagePicker()
        case .image:
            guard let image = model.image else {
                DDLogDebug("点击本地图片")
                if let url = model.urlString?.toUrl {
                    ImageHelper.previewAnyImage([url])
                }
                return
            }
            DDLogDebug("点击网络图片")
            ImageHelper.previewAnyImage([image])
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: itemWH, height: itemWH)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return itemSpace
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return itemSpace
    }
}


