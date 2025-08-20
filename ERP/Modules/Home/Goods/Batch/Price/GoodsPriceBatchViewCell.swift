//
//  GoodsPriceBatchViewCell.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit

class GoodsPriceBatchViewCell: UICollectionViewCell, Reusable {
    
    var priceChangeBlock: ((_ type: GoodsPriceType, _ value: String) -> ())?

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
            let attr1 = NSAttributedString(string: codeText, font: .medium(10), textColor: .hex(0x00B89F))
            let attr2 = NSAttributedString(string: " \(timeText)", font: .medium(10), textColor: .hex(0x808080))
            let attr3 = NSAttributedString(string: " \(sourceText)", font: .regular(10), textColor: .t81)
            let attr4 = NSAttributedString(string: " \(warehouse)", font: .regular(10), textColor: .t81)
            firstLabel.attributedText = attr1+attr2+attr3+attr4
            
            salePriceItemView.priceText = model.salesPrice
            costPriceItemView.priceText = model.costPrice
            tradePriceItemView.priceText = model.tradePrice
            counterPriceItemView.priceText = model.counterPrice

//            salePriceItemView.isHidden = model.salesPrice.isEmpty
//            costPriceItemView.isHidden = model.costPrice.isEmpty
//            tradePriceItemView.isHidden = model.tradePrice.isEmpty
//            counterPriceItemView.isHidden = model.counterPrice.isEmpty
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
    
    private lazy var firstLabel: UILabel = {
        let label = UILabel(font: .medium(10), textColor: .hex(0x00B89F))
        return label
    }()
    
    private lazy var priceStackView: UIStackView = {
        let view = UIStackView.HFreeFillStack(spacing: 8)
        return view
    }()
    
    private lazy var salePriceItemView: GoodsPriceBatchPriceItemView = {
        let view = GoodsPriceBatchPriceItemView(priceType: .salesPrice)
        view.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.priceChangeBlock?(.salesPrice, text)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var costPriceItemView: GoodsPriceBatchPriceItemView = {
        let view = GoodsPriceBatchPriceItemView(priceType: .costPrice)
        view.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.priceChangeBlock?(.costPrice, text)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var tradePriceItemView: GoodsPriceBatchPriceItemView = {
        let view = GoodsPriceBatchPriceItemView(priceType: .tradePrice)
        view.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.priceChangeBlock?(.tradePrice, text)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var counterPriceItemView: GoodsPriceBatchPriceItemView = {
        let view = GoodsPriceBatchPriceItemView(priceType: .counterPrice)
        view.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.priceChangeBlock?(.counterPrice, text)
        }).disposed(by: rx.disposeBag)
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

private extension GoodsPriceBatchViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(coverView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(countLabel)
        contentView.addSubview(firstLabel)
        contentView.addSubview(priceStackView)

        coverView.snp.makeConstraints { make in
            make.top.equalTo(12)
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
        
        priceStackView.snp.makeConstraints { make in
            make.top.equalTo(88)
            make.left.equalToSuperview().inset(12)
            make.height.equalTo(84)
        }
        
        priceStackView.addArrangedSubview(salePriceItemView)
        priceStackView.addArrangedSubview(costPriceItemView)
        priceStackView.addArrangedSubview(tradePriceItemView)
        priceStackView.addArrangedSubview(counterPriceItemView)

    }
}

