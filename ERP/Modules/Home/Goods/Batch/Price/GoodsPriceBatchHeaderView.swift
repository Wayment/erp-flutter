//
//  GoodsPriceBatchHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsPriceBatchHeaderView: UIView {
    
    let clickPartFilterRelay = PublishRelay<GoodsListPartFilterType>()
    let clickFullFilterRelay = PublishRelay<Void>()
    let changeRankRelay = PublishRelay<(String?, String?)>()
    
    private var priceRankType: GoodsPriceType = .salesPrice
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()
    
    private lazy var warehouseItemView: GoodsRankItemButton = {
        let btn = GoodsRankItemButton(filterType: .warehouse)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 2)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clickPartFilterRelay.accept(.warehouse)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var putTimeButton: GoodsRankItemButton = {
        let btn = GoodsRankItemButton(filterType: .putTime)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 2)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.putTime)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var priceButton: GoodsRankItemButton = {
        let btn = GoodsRankItemButton(filterType: .price)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 2)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.price)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var priceStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 10)
        return view
    }()
    
    private lazy var costPriceButton: GoodsPriceBatchHeaderPriceButton = {
        let view = GoodsPriceBatchHeaderPriceButton(priceType: .costPrice)
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectPriceType(.costPrice)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    private lazy var counterPriceButton: GoodsPriceBatchHeaderPriceButton = {
        let view = GoodsPriceBatchHeaderPriceButton(priceType: .counterPrice)
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectPriceType(.counterPrice)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    private lazy var salesPriceButton: GoodsPriceBatchHeaderPriceButton = {
        let view = GoodsPriceBatchHeaderPriceButton(priceType: .salesPrice)
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectPriceType(.salesPrice)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    private lazy var tradePriceButton: GoodsPriceBatchHeaderPriceButton = {
        let view = GoodsPriceBatchHeaderPriceButton(priceType: .tradePrice)
        view.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectPriceType(.tradePrice)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsPriceBatchHeaderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(stackView)
        addSubview(priceStackView)
        mk.setTopLine(color: .lineae)
        mk.setTopLine(color: .lineae, top: 44)
        stackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        priceStackView.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom).offset(8)
            make.height.equalTo(28)
            make.left.right.equalToSuperview().inset(12)
        }
        
        stackView.addArrangedSubview(warehouseItemView)
        stackView.addArrangedSubview(putTimeButton)
        stackView.addArrangedSubview(priceButton)
        
        priceStackView.addArrangedSubview(costPriceButton)
        priceStackView.addArrangedSubview(counterPriceButton)
        priceStackView.addArrangedSubview(salesPriceButton)
        priceStackView.addArrangedSubview(tradePriceButton)
    }
    
    func handleSelectSingleType(_ type: GoodsRankType) {
        putTimeButton.currentSelectedType = type
        priceButton.currentSelectedType = type

        if putTimeButton.isSelected {
            let orderByColumn = "storageTime"
            let isAsc = putTimeButton.isOrderByAsc ? "asc" : "desc"
            changeRankRelay.accept((orderByColumn, isAsc))
        } else if priceButton.isSelected {
            let orderByColumn = priceRankType.rawValue
            let isAsc = priceButton.isOrderByAsc ? "asc" : "desc"
            changeRankRelay.accept((orderByColumn, isAsc))
        }
    }
    
    
    func handleSelectPriceType(_ type: GoodsPriceType) {
        priceRankType = type
        priceStackView.arrangedSubviews.forEach { itemView in
            if let priceItemView = itemView as? GoodsPriceBatchHeaderPriceButton {
                priceItemView.selectedPriceType = type
            }
        }
    }

}


class GoodsPriceBatchHeaderPriceButton: UIButton {
    
    var selectedPriceType: GoodsPriceType = .salesPrice {
        didSet {
            isSelected = selectedPriceType == priceType
        }
    }
    
    private let priceType: GoodsPriceType
    
    init(priceType: GoodsPriceType) {
        self.priceType = priceType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        layer.cornerRadius = 4
        layer.masksToBounds = true
        titleLabel?.font = .regular(12)
        setTitle(priceType.name, for: .normal)
        setTitleColor(.t7f, for: .normal)
        setTitleColor(.theme, for: .selected)
        setBackgroundImage(UIImage(color: .hex(0xF7F7F7)), for: .normal)
        setBackgroundImage(UIImage(color: .hex(0xF7F7F7)), for: .highlighted)
        setBackgroundImage(UIImage(color: .hex(0xF6FAFF)), for: .selected)
    }
}

