//
//  SelectPhotoViewCell.swift
//  VillageModule
//
//  Created by Wyman on 2024/5/10.
//

import UIKit
import MarkhorKit
import Photos

enum SelectPhotoSource {
    case addImage
    case image
}

struct SelectPhotoModel {
    var sourceType: SelectPhotoSource
    /// 本地图片/本地视频封面
    var image: UIImage?
    /// 地址
    var urlString: String?
    /// 是否上传失败
    var isUploadFailed: Bool = false
}

class SelectPhotoViewCell: UICollectionViewCell, Reusable {
    
    var deleteImageBlock: ((_ model: SelectPhotoModel) -> ())?
    
    var isReadOnly: Bool = false {
        didSet {
            deleteButton.isHidden = isReadOnly
        }
    }
    
    var model: SelectPhotoModel? {
        didSet {
            guard let model = model else { return }
            faildView.isHidden = !model.isUploadFailed
            if let image = model.image {
                imageView.image = image
            } else {
                imageView.kf.setImage(with: model.urlString?.toUrl)
            }
        }
    }
    
    private lazy var containView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF9F9F9)
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        return view
    }()
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    private lazy var faildView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "upload_file_error"))
        view.contentMode = .scaleAspectFill
        view.isHidden = true
        return view
    }()

    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "common_delete_icon"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -10, left: -10, bottom: -10, right: -10)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let model = self?.model else { return }
            self?.deleteImageBlock?(model)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.addSubview(containView)
        containView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        containView.addSubview(imageView)
        containView.addSubview(faildView)
        contentView.addSubview(deleteButton)
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        deleteButton.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.right.equalTo(0)
        }
        faildView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

