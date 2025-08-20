//
//  GoodsSelectViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit

class GoodsSelectViewCell: UICollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            titleLabel.text = model.productName
            countLabel.text = "x\(model.stock)"
            
            let codeText = model.storeProductCode
            let date = model.createTime.erp.fullDate()
            let timeText = date?.customDateFormat("yyyy.MM.dd") ?? ""
            let sourceText = model.productSourceText
            let warehouse = model.erpWarehouseName
            let attr1 = NSAttributedString(string: codeText, font: .medium(12), textColor: .hex(0x00B89F))
            let attr2 = NSAttributedString(string: " \(timeText)", font: .medium(10), textColor: .hex(0x808080))
            let attr3 = NSAttributedString(string: " \(sourceText)", font: .regular(10), textColor: .t81)
            let attr4 = NSAttributedString(string: " \(warehouse)", font: .regular(10), textColor: .t81)
            firstLabel.attributedText = attr1+attr2+attr3+attr4

            let sAttr1 = NSAttributedString(string: "成本价", font: .regular(11), textColor: .hex(0x397BEC))
            let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0x397BEC))
            let sAttr3 = NSAttributedString(string: "\(model.costPrice)", font: .medium(15), textColor: .hex(0x397BEC))
            priceLabel.attributedText = sAttr1+sAttr2+sAttr3
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            selectButton.isSelected = isCustomSelected
        }
    }
    
    private lazy var selectButton: ThemeSelectButton = {
        let btn = ThemeSelectButton(type: .custom)
        btn.isUserInteractionEnabled = false
        return btn
    }()
    
    private lazy var backView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        return view
    }()
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t00)
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .ta9)
        return label
    }()
    
    private lazy var firstLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .hex(0x00B89F))
        return label
    }()
    
    private lazy var priceLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .regular(10), textColor: .hex(0x397BEC))
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xF6FAFF)
        label.layer.cornerRadius = 2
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

private extension GoodsSelectViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(selectButton)
        contentView.addSubview(backView)
        
        selectButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        backView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 42, bottom: 0, right: 12))
        }
        
        backView.addSubview(coverView)
        backView.addSubview(titleLabel)
        backView.addSubview(countLabel)
        backView.addSubview(firstLabel)
        backView.addSubview(priceLabel)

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
        firstLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(3)
            make.left.equalTo(titleLabel.snp.left)
        }
        
        priceLabel.snp.makeConstraints { make in
            make.bottom.equalTo(coverView.snp.bottom)
            make.left.equalTo(titleLabel)
        }
    }
}
