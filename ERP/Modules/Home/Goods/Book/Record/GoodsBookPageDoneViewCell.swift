//
//  GoodsBookPageDoneViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit


class GoodsBookPageDoneViewCell: UICollectionViewCell, Reusable {

    var model: ReservationModel? {
        didSet {
            guard let model else { return }
            coverView.urlString = model.productImage
            titleLabel.text = model.productName
            countLabel.text = "x\(model.salesNum)"
            
            let noAttr1 = NSAttributedString(string: model.storeProductCode, font: .medium(10), textColor: .hex(0x00B89F))
            let noAttr2 = NSAttributedString(string: " \(model.createTime)", font: .medium(10), textColor: .hex(0x808080))
            noLabel.attributedText = noAttr1 + noAttr2
            
            var sallesCustomerName = "未知客户"
            if let name = model.sallesCustomerName, !name.isEmpty {
                sallesCustomerName = name
            }
            clientLabel.text = "\(sallesCustomerName) \(model.salesName ?? "")"
            
            let priceAttr1 = NSAttributedString(string: "定金", font: .regular(10), textColor: .t11)
            let priceAttr2 = NSAttributedString(string: " ¥\(model.salesPrice.dollorString())", font: .medium(16), textColor: .t11)
            priceLabel.attributedText = priceAttr1 + priceAttr2
        }
    }
    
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
    private lazy var noLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .ta9)
        return label
    }()
    private lazy var clientLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t81)
        return label
    }()
    private lazy var priceLabel: UILabel = {
        let label = UILabel()
        return label
    }()


    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension GoodsBookPageDoneViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        contentView.mk.setTopLine(color: .lineae, top: 89)
        
        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(noLabel)
        contentView.addSubview(clientLabel)
        contentView.addSubview(priceLabel)
        coverView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 64, height: 64))
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(9)
            make.left.equalTo(coverView.snp.right).offset(10)
            make.right.equalTo(-28)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        noLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(titleLabel.snp.bottom).offset(3)
        }
        clientLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(noLabel.snp.bottom).offset(2)
        }
        priceLabel.snp.makeConstraints { make in
            make.bottom.equalTo(coverView.snp.bottom)
            make.right.equalTo(-12)
        }
        
    }
}
