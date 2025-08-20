//
//  ImportImageAddViewCell.swift
//  ERP
//
//  Created by wyman on 2025/3/26.
//

import UIKit
import MarkhorKit


class ImportImageAddViewCell: UICollectionViewCell, Reusable {

    var model: ImportImageModel? {
        didSet {
            
        }
    }
    
    var isFirst: Bool = false {
        didSet {
            tagView.isHidden = !isFirst
            if isFirst {
                titleLabel.text = "正面主图"
                iconView.image = UIImage(named: "import_image_major")
            } else {
                titleLabel.text = "添加图片"
                iconView.image = UIImage(named: "import_image_add")
            }
        }
    }
    
    private lazy var containView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        view.layer.borderWidth = 0.5
        return view
    }()
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "import_image_add"))
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t7f)
        label.text = "添加图片"
        return label
    }()
    
    private lazy var tagView: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .hex(0xD4D4D4))
        label.text = "主图"
        label.backgroundColor = .hex(0xF5F5F5)
        label.textAlignment = .center
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension ImportImageAddViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(containView)
        contentView.addSubview(tagView)
        containView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(8)
        }
        tagView.snp.makeConstraints { make in
            make.top.left.equalTo(containView)
            make.size.equalTo(CGSize(width: 25, height: 13))
        }
        
        containView.addSubview(iconView)
        containView.addSubview(titleLabel)
        iconView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(18)
            make.width.height.equalTo(28)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-4)
        }
    }
}
