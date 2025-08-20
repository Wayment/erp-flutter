//
//  GoodsListViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit


class GoodsListViewCell: UICollectionViewCell, Reusable {
    
    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            statusView.text = model.status.rawValue.erp.commonDataLabel(.business_product_status)
            statusView.isHidden = model.status != .putoff
            waitStatusView.isHidden = model.status != .wait
            titleLabel.text = model.productName
            countLabel.text = "x\(model.stock)"
            
            var timeText = model.createTime.split(separator: " ").first.map(String.init) ?? model.createTime
            timeText = timeText.replacingOccurrences(of: "-", with: ".")
            
            let fromAttr1 = NSAttributedString(string: "\(model.storeProductCode)", font: .medium(12), textColor: .hex(0x00B89F))
            let fromAttr2 = NSAttributedString(string: " \(timeText)", font: .medium(10), textColor: .hex(0x808080))
            let fromAttr3 = NSAttributedString(string: " \(model.erpBrandName)", font: .regular(10), textColor: .hex(0x808080))
            detailLabel.attributedText = fromAttr1+fromAttr2+fromAttr3
            
            let sourceText = model.productSourceText
            var customerName = ""
            if model.customerName.count > 0 {
                customerName = model.customerName
            }
            fromLabel.text = "\(sourceText) \(customerName) \(model.erpWarehouseName)"
            deaprtLabel.text = "\(model.deptName)"
            
            let tradePrice = model.tradePrice
            let counterPrice = model.counterPrice
            let costPrice = model.costPrice
            let salesPrice = model.salesPrice
            var firstPriceText = ""
            if tradePrice.count > 0 {
                firstPriceText += "同行 ¥\(tradePrice)"
            }
            if counterPrice.count > 0 {
                if firstPriceText.count > 0 {
                    firstPriceText += " "
                }
                firstPriceText += "专柜 ¥\(counterPrice)"
            }
            firstPriceLabel.text = firstPriceText
            
            let sAttr1 = NSAttributedString(string: "成本价", font: .regular(11), textColor: .hex(0x397BEC))
            let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0x397BEC))
            let sAttr3 = NSAttributedString(string: "\(costPrice)", font: .medium(15), textColor: .hex(0x397BEC))
            secondPriceLabel.attributedText = sAttr1+sAttr2+sAttr3
            thirdPriceLabel.isHidden = true
            if salesPrice.count > 0 {
                thirdPriceLabel.isHidden = false
                let sAttr1 = NSAttributedString(string: "销售价", font: .regular(11), textColor: .hex(0xFF770B))
                let sAttr2 = NSAttributedString(string: "¥", font: .medium(11), textColor: .hex(0xFF770B))
                let sAttr3 = NSAttributedString(string: "\(salesPrice)", font: .medium(15), textColor: .hex(0xFF770B))
                thirdPriceLabel.attributedText = sAttr1+sAttr2+sAttr3
            }
        }
    }
    
    private lazy var coverView: GoodsSampleImageView = {
        let view = GoodsSampleImageView()
        return view
    }()
    
    private lazy var waitStatusView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "goods_list_status_wait"))
        return view
    }()
    
    private lazy var statusView: UILabel = {
        let label = UILabel(font: .medium(13), textColor: .white)
        label.textAlignment = .center
        label.backgroundColor = .hex(0x000000, alpha: 0.5)
        return label
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t00)
        return label
    }()
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .ta9)
        return label
    }()
    private lazy var detailLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .hex(0x00B89F))
        return label
    }()
    private lazy var fromLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t81)
        return label
    }()
    private lazy var deaprtLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t81)
        label.isHidden = true
        return label
    }()
    private lazy var firstPriceLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .regular(9), textColor: .t81)
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xFAFAFA)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        return label
    }()
    private lazy var secondPriceLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .medium(16), textColor: .hex(0x397BEC))
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xF6FAFF)
        label.layer.cornerRadius = 2
        label.layer.masksToBounds = true
        return label
    }()
    private lazy var thirdPriceLabel: EdgeInsetLabel = {
        let label = EdgeInsetLabel(font: .medium(16), textColor: .hex(0xFF770B))
        label.textInsets = UIEdgeInsets(top: 2, left: 4, bottom: 2, right: 4)
        label.backgroundColor = .hex(0xFEF2E8)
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

private extension GoodsListViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(coverView)
        coverView.addSubview(statusView)
        coverView.addSubview(waitStatusView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(detailLabel)
        contentView.addSubview(fromLabel)
        contentView.addSubview(deaprtLabel)
        contentView.addSubview(firstPriceLabel)
        contentView.addSubview(secondPriceLabel)
        contentView.addSubview(thirdPriceLabel)
        
        coverView.snp.makeConstraints { make in
            make.top.left.equalTo(12)
            make.width.height.equalTo(101)
        }
        statusView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(24)
        }
        waitStatusView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(9)
            make.left.equalTo(123)
            make.right.equalTo(-32)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(34)
            make.left.equalTo(123)
        }
        fromLabel.snp.makeConstraints { make in
            make.top.equalTo(detailLabel.snp.bottom).offset(6)
            make.left.equalTo(123)
        }
        deaprtLabel.snp.makeConstraints { make in
            make.top.equalTo(fromLabel.snp.bottom).offset(6)
            make.left.equalTo(123)
        }
        firstPriceLabel.snp.makeConstraints { make in
            make.top.equalTo(fromLabel.snp.bottom).offset(16)
            make.left.equalTo(123)
        }
        secondPriceLabel.snp.makeConstraints { make in
            make.top.equalTo(firstPriceLabel.snp.bottom).offset(6)
            make.left.equalTo(123)
        }
        thirdPriceLabel.snp.makeConstraints { make in
            make.top.equalTo(secondPriceLabel.snp.top)
            make.left.equalTo(secondPriceLabel.snp.right).offset(4)
        }
    }
}
