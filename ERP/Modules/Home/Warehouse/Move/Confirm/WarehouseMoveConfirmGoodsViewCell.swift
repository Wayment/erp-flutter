//
//  WarehouseMoveConfirmGoodsViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit


class WarehouseMoveConfirmGoodsViewCell: PZSwipedCollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            titleLabel.text = model.productName
            countLabel.text = "x\(model.stock)"
            codeLabel.text = model.storeProductCode
            warehouseLabel.text = model.erpWarehouseName
            
            let sAttr1 = NSAttributedString(string: "成本价", font: .regular(11), textColor: .hex(0x397BEC))
            let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0x397BEC))
            let sAttr3 = NSAttributedString(string: "\(model.costPrice)", font: .medium(15), textColor: .hex(0x397BEC))
            priceLabel.attributedText = sAttr1+sAttr2+sAttr3
        }
    }
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t00)
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .ta9)
        return label
    }()
    
    private lazy var codeLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .hex(0x00B89F))
        return label
    }()

    private lazy var warehouseLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        return label
    }()
    
    private lazy var priceLabel: UILabel = {
        let label = EdgeInsetLabel(font: .medium(16), textColor: .hex(0x397BEC))
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xF6FAFF)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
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

private extension WarehouseMoveConfirmGoodsViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8

        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(codeLabel)
        contentView.addSubview(warehouseLabel)
        contentView.addSubview(priceLabel)

        coverView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
            make.width.height.equalTo(64)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(coverView.snp.right).offset(10)
            make.right.equalTo(-24)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        codeLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(2)
            make.left.equalTo(titleLabel.snp.left)
        }
        warehouseLabel.snp.makeConstraints { make in
            make.top.equalTo(codeLabel.snp.bottom).offset(2)
            make.left.equalTo(titleLabel.snp.left)
        }
        priceLabel.snp.makeConstraints { make in
            make.top.equalTo(warehouseLabel.snp.bottom).offset(2)
            make.left.equalTo(titleLabel.snp.left)
        }
        
    }
}
