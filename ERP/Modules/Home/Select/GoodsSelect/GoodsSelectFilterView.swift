//
//  GoodsSelectFilterView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsSelectFilterView: UIView {
    
    let clickPartFilterRelay = PublishRelay<GoodsListPartFilterType>()
    let clickFullFilterRelay = PublishRelay<Void>()
    let changeRankRelay = PublishRelay<(String?, String?)>()
    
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

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsSelectFilterView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .lineae)
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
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
