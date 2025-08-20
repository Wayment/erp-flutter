//
//  GoodsListFilterView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsListFilterView: UIView {
    
    let clickPartFilterRelay = PublishRelay<GoodsListPartFilterType>()
    let clickFullFilterRelay = PublishRelay<Void>()
    let changeRankRelay = PublishRelay<(String?, String?)>()

    private lazy var warehouseButton: GoodsRankItemButton = {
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
    
    private lazy var topStackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()
    
    private lazy var statusButton: UIButton = {
        let btn = buildMoreButton(title: "商品状态")
        btn.mk.setConstraintSize(CGSize(width: 86.scale, height: 28))
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clickPartFilterRelay.accept(.status)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    private lazy var fromButton: UIButton = {
        let btn = buildMoreButton(title: "来源")
        btn.mk.setConstraintSize(CGSize(width: 60.scale, height: 28))
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clickPartFilterRelay.accept(.source)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    private lazy var brandButton: UIButton = {
        let btn = buildMoreButton(title: "品牌")
        btn.mk.setConstraintSize(CGSize(width: 60.scale, height: 28))
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clickPartFilterRelay.accept(.brand)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    private lazy var categoryButton: UIButton = {
        let btn = buildMoreButton(title: "品类")
        btn.mk.setConstraintSize(CGSize(width: 60.scale, height: 28))
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clickPartFilterRelay.accept(.category)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var allButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("筛选", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_tools_all"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 3)
        btn.mk.setConstraintSize(CGSize(width: 44.scale, height: 28))
        btn.rx.tap.bind(to: clickFullFilterRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var bottomStackView: UIStackView = {
        let view = UIStackView.HFreeFillLimitStack()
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

private extension GoodsListFilterView {
    func setupUI() {
        backgroundColor = .white
        addSubview(topStackView)
        addSubview(bottomStackView)
        topStackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        bottomStackView.snp.makeConstraints { make in
            make.bottom.equalTo(-8)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(28)
        }
        topStackView.addArrangedSubview(warehouseButton)
        topStackView.addArrangedSubview(putTimeButton)
        topStackView.addArrangedSubview(priceButton)
        
        bottomStackView.addArrangedSubview(statusButton)
        bottomStackView.addArrangedSubview(fromButton)
        bottomStackView.addArrangedSubview(brandButton)
        bottomStackView.addArrangedSubview(categoryButton)
        bottomStackView.addArrangedSubview(allButton)
    }
    
    func handleSelectSingleType(_ type: GoodsRankType) {
        putTimeButton.currentSelectedType = type
        priceButton.currentSelectedType = type
        
        if putTimeButton.isSelected {
            let orderByColumn = "storageTime"
            let isAsc = putTimeButton.isOrderByAsc ? "asc" : "desc"
            changeRankRelay.accept((orderByColumn, isAsc))
        } else if priceButton.isSelected {
            let orderByColumn = "costPrice"
            let isAsc = priceButton.isOrderByAsc ? "asc" : "desc"
            changeRankRelay.accept((orderByColumn, isAsc))
        }
    }
    
    func buildMoreButton(title: String) -> UIButton {
        let btn = UIButton()
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.hex(0x7F7F7F), for: .normal)
        btn.setTitleColor(.hex(0x397BEC), for: .selected)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_more_normal"), for: .normal)
        btn.setImage(UIImage(named: "filter_more_selected"), for: .selected)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.backgroundColor = .hex(0xF9F9F9)
        btn.layer.cornerRadius = 4
        btn.layer.masksToBounds = true
        return btn
    }
}
