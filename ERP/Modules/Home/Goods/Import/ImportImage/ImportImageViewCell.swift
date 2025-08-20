//
//  ImportImageViewCell.swift
//  ERP
//
//  Created by wyman on 2025/3/26.
//

import UIKit
import MarkhorKit

enum ImportImageSource {
    case image
    case add
}

struct ImportImageModel {
    var sourceType: ImportImageSource
    var urlString: String?
}

class ImportImageViewCell: UICollectionViewCell, Reusable {
    
    var deleteBlock: (() -> ())?
    
    var isFirst: Bool = false {
        didSet {
            tagView.isHidden = !isFirst
        }
    }
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        view.backgroundColor = .lightGray
        view.layer.masksToBounds = true
        return view
    }()
    
    private lazy var tagView: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .hex(0xD4D4D4))
        label.text = "主图"
        label.backgroundColor = .hex(0xF5F5F5)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "import_image_delete"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.deleteBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    var model: ImportImageModel? {
        didSet {
            guard let model else { return }
            imageView.kf.setImage(with: model.urlString?.toUrl)
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension ImportImageViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(imageView)
        contentView.addSubview(tagView)
        contentView.addSubview(deleteButton)
        imageView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(8)
        }
        tagView.snp.makeConstraints { make in
            make.top.left.equalTo(imageView)
            make.size.equalTo(CGSize(width: 25, height: 13))
        }
        deleteButton.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.top).offset(-8)
            make.right.equalTo(imageView.snp.right).offset(8)
            make.size.equalTo(CGSize(width: 16, height: 16))
        }
    }
}
