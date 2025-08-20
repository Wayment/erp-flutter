//
//  WarehouseFilterView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit
import RxRelay

enum WarehouseFilterType: String {
    case none
    case amount = "stockNum"
    case month  = "inputNum"
    case cost   = "costPrice"
    
    var title: String? {
        switch self {
        case .none:
            return "默认排序"
        case .amount:
            return "库存"
        case .month:
            return "本月入库"
        case .cost:
            return "总成本"
        }
    }
    var normalImage: UIImage? {
        switch self {
        case .none:
            return nil
        default:
            return UIImage(named: "list_option_rank_normal")
        }
    }
    ///正序图片
    var ascImage: UIImage? {
        return UIImage(named: "list_option_rank_up")
    }
    /// 倒序图片
    var descImage: UIImage? {
        return UIImage(named: "list_option_rank_down")
    }
}

class WarehouseFilterView: UIView {
    
    let selectOrderTypeRelay = PublishRelay<(WarehouseFilterType, Bool)>()
    
    private lazy var defaultButton: WarehouseFilterButton = {
        let btn = WarehouseFilterButton(filterType: .none)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.none)
        }).disposed(by: rx.disposeBag)
        btn.isSelected = true
        return btn
    }()
    
    private lazy var amountButton: WarehouseFilterButton = {
        let btn = WarehouseFilterButton(filterType: .amount)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.amount)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var monthButton: WarehouseFilterButton = {
        let btn = WarehouseFilterButton(filterType: .month)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.month)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var costButton: WarehouseFilterButton = {
        let btn = WarehouseFilterButton(filterType: .cost)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectSingleType(.cost)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 0)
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

private extension WarehouseFilterView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .lineae)
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        stackView.addArrangedSubview(defaultButton)
        stackView.addArrangedSubview(amountButton)
        stackView.addArrangedSubview(monthButton)
        stackView.addArrangedSubview(costButton)
    }
    
    func handleSelectSingleType(_ type: WarehouseFilterType) {
        defaultButton.currentSelectedType = type
        amountButton.currentSelectedType = type
        monthButton.currentSelectedType = type
        costButton.currentSelectedType = type
        
        switch type {
        case .none:
            selectOrderTypeRelay.accept((type, false))
        case .amount:
            selectOrderTypeRelay.accept((type, amountButton.isOrderByAsc))
        case .month:
            selectOrderTypeRelay.accept((type, monthButton.isOrderByAsc))
        case .cost:
            selectOrderTypeRelay.accept((type, costButton.isOrderByAsc))
        }
    }
}


class WarehouseFilterButton: UIButton {
    
    var currentSelectedType: WarehouseFilterType = .none {
        didSet {
            isSelected = type == currentSelectedType
            
            guard type != .none else { return }
            /// 点击还要判断正反a
            if isSelected {
                isOrderByAsc = !isOrderByAsc
                if isOrderByAsc {
                    setImage(type.ascImage, for: .selected)
                } else {
                    setImage(type.descImage, for: .selected)
                }
            } else {
                /// 重置
                isOrderByAsc = false
            }
        }
    }
    
    /// 是否正序
    var isOrderByAsc: Bool = false
    
    var type: WarehouseFilterType
    
    init(filterType: WarehouseFilterType) {
        self.type = filterType
        super.init(frame: .zero)
        setImage(type.normalImage, for: .normal)
        setTitle(type.title, for: .normal)
        setTitleColor(.t11, for: .normal)
        setTitleColor(.theme, for: .selected)
        titleLabel?.font = .regular(14)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
