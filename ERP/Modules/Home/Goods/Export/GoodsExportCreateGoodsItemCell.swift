//
//  GoodsExportCreateGoodsItemCell.swift
//  ERP
//
//  Created by wyman on 2025/1/26.
//

import UIKit
import MarkhorKit

class GoodsExportCreateGoodsItemModel: NSObject {
    var goods: GoodsModel
    var inputPrice: Double
    var amount: Int
    var reserveId: Int?
    var editOrderGoodsModel: OrderGoodsModel?
    
    init(goods: GoodsModel) {
        self.goods = goods
        self.inputPrice = -1
        self.amount = 1
    }
    
    init(reserveModel: ReservationModel) {
        var goods = GoodsModel()
        goods.erpProductId = reserveModel.erpProductId
        goods.productImage = reserveModel.productImage
        goods.productName = reserveModel.productName
        goods.storeProductCode = reserveModel.storeProductCode
        goods.costPrice = reserveModel.costPrice.dollorString()
        self.goods = goods
        self.inputPrice = reserveModel.salesPrice
        self.amount = reserveModel.salesNum
        self.reserveId = reserveModel.erpReservationId
    }
    
    init(orderGoods: OrderGoodsModel) {
        var goods = GoodsModel()
        goods.erpProductId = orderGoods.erpProductId
        goods.productImage = orderGoods.productImage
        goods.productName = orderGoods.productName
        goods.storeProductCode = orderGoods.storeProductCode
        goods.costPrice = orderGoods.costPirce
        self.goods = goods
        self.inputPrice = orderGoods.productAmount
        self.amount = orderGoods.productNum
        self.reserveId = orderGoods.erpReservationId
        self.editOrderGoodsModel = orderGoods
    }
}


class GoodsExportCreateGoodsItemCell: UICollectionViewCell, Reusable {
    
    var countChangeBlock: ((_ count: Int) -> ())?
    var priceChangeBlock: ((_ price: Double) -> ())?
    
    var model: GoodsExportCreateGoodsItemModel? {
        didSet {
            guard let model else { return }
            let goods = model.goods
            coverView.urlString = goods.productImage
            titleLabel.text = goods.productName
            codeLabel.text = goods.storeProductCode
            costLabel.text = "成本价¥\(goods.costPrice)"
            if model.inputPrice >= 0 {
                priceView.textField.text = "\(model.inputPrice)"
            } else {
                priceView.textField.text = nil
            }
            amountView.count = model.amount
            
            if let editModel = model.editOrderGoodsModel {
                if editModel.status == .complte {
                    amountView.isHidden = true
                    priceView.textField.textColor = .t18
                    priceView.headerLabel.textColor = .t18
                } else {
                    amountView.isHidden = true
                    priceView.textField.textColor = .ta9
                    priceView.headerLabel.textColor = .ta9
                }
            } else {
                amountView.isHidden = false
                priceView.textField.textColor = .t18
                priceView.headerLabel.textColor = .t18
                isUserInteractionEnabled = true
            }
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
    
    private lazy var codeLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .hex(0x7C7975))
        return label
    }()
    
    private lazy var costLabel: UILabel = {
        let label = UILabel(font: .regular(9), textColor: .theme)
        label.isHidden = true
        return label
    }()
    
    private lazy var priceView: GoodsPriceInputView = {
        let view = GoodsPriceInputView()
        view.changePriceBlock = {[weak self] price in
            self?.priceChangeBlock?(price)
        }
        return view
    }()
    
    private lazy var amountView: AmountOperationView = {
        let view = AmountOperationView()
        view.countWidth = 32
        view.minCount = 0
        view.countChangeBlock = {[weak self]  count in
            self?.countChangeBlock?(count)
        }
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension GoodsExportCreateGoodsItemCell {
    
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(codeLabel)
        contentView.addSubview(costLabel)
        contentView.addSubview(priceView)
        contentView.addSubview(amountView)
        coverView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 64, height: 64))
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(coverView.snp.top)
            make.left.equalTo(coverView.snp.right).offset(10)
            make.right.equalTo(-16)
        }
        codeLabel.snp.makeConstraints { make in
            make.left.equalTo(titleLabel.snp.left)
            make.top.equalTo(titleLabel.snp.bottom).offset(1)
        }
        costLabel.snp.makeConstraints { make in
            make.bottom.equalTo(codeLabel.snp.bottom)
            make.left.equalTo(codeLabel.snp.right).offset(6)
        }
        priceView.snp.makeConstraints { make in
            make.bottom.equalTo(-8)
            make.left.equalTo(titleLabel.snp.left)
            make.size.equalTo(CGSize(width: 170, height: 26))
        }
        amountView.snp.makeConstraints { make in
            make.bottom.equalTo(-8)
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 84, height: 26))
        }
    }
}
