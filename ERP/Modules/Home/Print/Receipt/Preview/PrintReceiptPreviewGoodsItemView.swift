//
//  PrintReceiptPreviewGoodsItemView.swift
//  ERP
//
//  Created by wyman on 2025/4/29.
//

import UIKit
import MarkhorKit

struct PrintReceiptPreviewGoodsItemModel {
    var code: String?
    var name: String?
    var category: String?
    var count: String?
    var price: String?
    
    static func chineseTitle() -> PrintReceiptPreviewGoodsItemModel {
        var model = PrintReceiptPreviewGoodsItemModel()
        model.code = "商品编号"
        model.name = "商品名称"
        model.category = "类别"
        model.count = "数量"
        model.price = "金额"
        return model
    }
    
    static func englishTitle() -> PrintReceiptPreviewGoodsItemModel {
        var model = PrintReceiptPreviewGoodsItemModel()
        model.code = "Code"
        model.name = "Description"
        model.category = "Category"
        model.count = "Amount"
        model.price = "Price"
        return model
    }
    
    func getItemView() -> PrintReceiptPreviewGoodsItemView {
        let itemView = PrintReceiptPreviewGoodsItemView(itemModel: self)
        itemView.snp.makeConstraints { make in
            make.height.equalTo(14)
        }
        return itemView
    }
}

extension OrderGoodsModel {
    func toReceiptItemModel() -> PrintReceiptPreviewGoodsItemModel {
        var model = PrintReceiptPreviewGoodsItemModel()
        model.code = storeProductCode
        model.name = productName
        model.category = erpCategoryName
        model.count = "\(productNum)"
        model.price = "\(productAmount.dollorString())"
        return model
    }
}

class PrintReceiptPreviewGoodsItemView: UIView {
    
    var itemModel: PrintReceiptPreviewGoodsItemModel
    
    lazy var codeLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.text = itemModel.code
        return label
    }()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.text = itemModel.name
        return label
    }()
    
    lazy var categoryLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.text = itemModel.category
        return label
    }()
    
    lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.text = itemModel.count
        return label
    }()
    
    lazy var priceLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t11)
        label.numberOfLines = 2
        label.textAlignment = .center
        label.text = itemModel.price
        return label
    }()

    init(itemModel: PrintReceiptPreviewGoodsItemModel) {
        self.itemModel = itemModel
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension PrintReceiptPreviewGoodsItemView {
    func setupUI() {
        addSubview(codeLabel)
        addSubview(nameLabel)
        addSubview(categoryLabel)
        addSubview(countLabel)
        addSubview(priceLabel)
        
        codeLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(-230)
            make.centerY.equalToSuperview()
        }
        nameLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(-102)
            make.centerY.equalToSuperview()
        }
        categoryLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(38)
            make.centerY.equalToSuperview()
        }
        countLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(145)
            make.centerY.equalToSuperview()
        }
        priceLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview().offset(236)
            make.centerY.equalToSuperview()
        }
        
        if itemModel.code == "商品编号" {
            codeLabel.font = .semibold(10)
            nameLabel.font = .semibold(10)
            categoryLabel.font = .semibold(10)
            countLabel.font = .semibold(10)
            priceLabel.font = .semibold(10)
        } else if itemModel.code == "Code" {
            codeLabel.font = .systemFont(ofSize: 10, weight: .thin)
            nameLabel.font = .systemFont(ofSize: 10, weight: .thin)
            categoryLabel.font = .systemFont(ofSize: 10, weight: .thin)
            countLabel.font = .systemFont(ofSize: 10, weight: .thin)
            priceLabel.font = .systemFont(ofSize: 10, weight: .thin)
        }
    }
}
