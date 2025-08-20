//
//  EmptyDataView.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit

class EmptyDataView: UIView {
    
    var placeholder: String? {
        didSet {
            textLabel.text = placeholder
        }
    }
    
    private lazy var contentView: UIView = {
        let view = UIView(frame: CGRect.zero)
        return view
    }()
    
    lazy var imageView: UIImageView = {
        let imageView = UIImageView(frame: CGRect.zero)
        imageView.image = UIImage(named: "empty_icon_1")
        return imageView
    }()
    
    lazy var textLabel: UILabel = {
        let textLabel = UILabel(frame: CGRect.zero)
        textLabel.textColor = .hex(0x999999)
        textLabel.font = .regular(14)
        textLabel.textAlignment = .center
        textLabel.numberOfLines = 0
        textLabel.text = "暂无相关内容"
        return textLabel
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension EmptyDataView {
    func setupUI() {
        addSubview(contentView)
        contentView.addSubview(imageView)
        contentView.addSubview(textLabel)
        
        contentView.snp.makeConstraints { make in
            make.top.equalTo(150.scale)
            make.centerX.equalToSuperview()
            make.width.equalToSuperview()
        }
        imageView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.centerX.equalToSuperview()
        }
        textLabel.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(6)
            make.centerX.equalToSuperview()
            make.left.equalTo(16)
            make.right.equalTo(-16)
            make.bottom.equalToSuperview()
        }

    }
}
