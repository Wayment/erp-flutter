//
//  SelectPhotoAddViewCell.swift
//  VillageModule
//
//  Created by Wyman on 2024/6/26.
//

import UIKit
import MarkhorKit

class SelectPhotoAddViewCell: UICollectionViewCell, Reusable {
    
    var addType: SelectPhotoSource = .addImage {
        didSet {
            imageView.image = UIImage(named: "select_photo_add_image")
            titleLabel.text = "添加图片"
        }
    }
    
    private lazy var containView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF5F5F5)
        view.layer.cornerRadius = 12
        view.layer.masksToBounds = true
        view.layer.borderColor = UIColor.hex(0xEBEBEB).cgColor
        view.layer.borderWidth = 1.0
        return view
    }()
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let lable = UILabel()
        lable.font = .regular(10)
        lable.textColor = .t7f
        return lable
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

}

private extension SelectPhotoAddViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(containView)
        containView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        containView.addSubview(imageView)
        containView.addSubview(titleLabel)
        imageView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(-14)
            make.size.equalTo(CGSize(width: 28, height: 28))
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(imageView.snp.bottom).offset(12)
        }
    }
}
