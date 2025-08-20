//
//  GoodsBatchHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsBatchHeaderView: UIView {
    
    let clickPartFilterRelay = PublishRelay<GoodsListPartFilterType>()
    let clickFullFilterRelay = PublishRelay<Void>()
    let changeRankRelay = PublishRelay<(String?, String?)>()
    
    var bathcType: GoodsBatchType = .puton
    
    var count: Int = 0 {
        didSet {
            switch bathcType {
            case .puton:
                countLabel.text = "已下架商品：\(count)件"
            case .putoff:
                countLabel.text = "已上架商品：\(count)件"
            case .lock:
                countLabel.text = "可锁定商品：\(count)件"
            case .unlock:
                countLabel.text = "可解锁商品：\(count)件"
            case .price:
                countLabel.text = "可改价商品：\(count)件"
            }
        }
    }
    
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
    
    private lazy var allButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("筛选", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_tools_all"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 3)
        btn.rx.tap.bind(to: clickFullFilterRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .theme)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsBatchHeaderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(stackView)
        addSubview(countLabel)
        mk.setTopLine(color: .lineae)
        mk.setTopLine(color: .lineae, top: 44)
        stackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        countLabel.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom).offset(12)
            make.centerX.equalToSuperview()
        }
        
        stackView.addArrangedSubview(warehouseItemView)
        stackView.addArrangedSubview(putTimeButton)
        stackView.addArrangedSubview(allButton)
    }
    
    func handleSelectSingleType(_ type: GoodsRankType) {
        putTimeButton.currentSelectedType = type
        
        if putTimeButton.isSelected {
            let orderByColumn = "storageTime"
            let isAsc = putTimeButton.isOrderByAsc ? "asc" : "desc"
            changeRankRelay.accept((orderByColumn, isAsc))
        }
    }
}

