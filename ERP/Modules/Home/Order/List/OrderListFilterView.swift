//
//  OrderListFilterView.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit
import SwiftDate
import RxRelay


enum GoodsExportFilterTimeType {
    case day
    case week
    case month
    case all
    
    var title: String {
        switch self {
        case .day:  return "今日"
        case .week: return "本周"
        case .month:return "本月"
        case .all:  return "全部"
        }
    }
}

enum GoodsExportFilterOptionType {
    case sales
    case other
    case all
    
    var title: String {
        switch self {
        case .sales:    return "销售单"
        case .other:    return "其他出库"
        case .all:      return "全部"
        }
    }
}

class OrderListFilterView: UIView {
    
    let changeSalerTypeRelay = PublishRelay<OrderSalesType?>()
    let changeTimeRelay = PublishRelay<(Date?, Date?)>()

    private lazy var timeStackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()
    
    private lazy var optionStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 10)
        return view
    }()
    
    private lazy var dayButton: UIButton = {
        let btn = buildTimeButton(type: .day)
        btn.isSelected = true
        return btn
    }()
    private lazy var weekButton: UIButton = {
        let btn = buildTimeButton(type: .week)
        return btn
    }()
    private lazy var monthButton: UIButton = {
        let btn = buildTimeButton(type: .month)
        return btn
    }()
    private lazy var allTimeButton: UIButton = {
        let btn = buildTimeButton(type: .all)
        return btn
    }()
    
    private lazy var salesOptionButton: UIButton = {
        let btn = buildOptionButton(type: .sales)
        return btn
    }()
    
    private lazy var otherOptionButton: UIButton = {
        let btn = buildOptionButton(type: .other)
        return btn
    }()
    
    private lazy var allOptionButton: UIButton = {
        let btn = buildOptionButton(type: .all)
        btn.isSelected = true
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func updateSaleType(_ type: OrderSalesType?) {
        salesOptionButton.isSelected = type == .sale
        otherOptionButton.isSelected = type == .other
        allOptionButton.isSelected = type == nil
    }

}

private extension OrderListFilterView {
    func setupUI() {
        backgroundColor = .white
        addSubview(timeStackView)
        addSubview(optionStackView)
        mk.setTopLine(color: .lineae)
        mk.setTopLine(color: .lineae, top: 44)
        timeStackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        optionStackView.snp.makeConstraints { make in
            make.top.equalTo(timeStackView.snp.bottom).offset(8)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(28)
        }
        
        timeStackView.addArrangedSubview(dayButton)
        timeStackView.addArrangedSubview(weekButton)
        timeStackView.addArrangedSubview(monthButton)
        timeStackView.addArrangedSubview(allTimeButton)
        
        optionStackView.addArrangedSubview(salesOptionButton)
        optionStackView.addArrangedSubview(otherOptionButton)
        optionStackView.addArrangedSubview(allOptionButton)
    }
    
    func buildTimeButton(type: GoodsExportFilterTimeType) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(type.title, for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.setTitleColor(.theme, for: .selected)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] _ in
            self?.handleSelectTimeButton(type)
        }).disposed(by: rx.disposeBag)
        return btn
    }
    
    func buildOptionButton(type: GoodsExportFilterOptionType) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(type.title, for: .normal)
        btn.setTitleColor(.t7f, for: .normal)
        btn.setTitleColor(.theme, for: .selected)
        btn.titleLabel?.font = .regular(14)
        btn.setBackgroundImage(UIImage(color: .tf9), for: .normal)
        btn.setBackgroundImage(UIImage(color: .tf9), for: .highlighted)
        btn.setBackgroundImage(UIImage(color: .hex(0xF6FAFF)), for: .selected)
        btn.layer.cornerRadius = 4
        btn.layer.masksToBounds = true
        btn.rx.tap.subscribe(onNext: {[weak self] _ in
            self?.handleSelectOptionButton(type)
        }).disposed(by: rx.disposeBag)
        return btn
    }
    
    func handleSelectTimeButton(_ type: GoodsExportFilterTimeType) {
        dayButton.isSelected = type == .day
        weekButton.isSelected = type == .week
        monthButton.isSelected = type == .month
        allTimeButton.isSelected = type == .all
        
        let gegion = DateInRegion(region: .local)
        var beginDate: Date?
        var endDate: Date?
        switch type {
        case .day:
            beginDate = gegion.dateAt(.startOfDay).date
            endDate = gegion.dateAt(.endOfDay).date
        case .week:
            beginDate = gegion.dateAt(.startOfWeek).date+1.days
            endDate = gegion.dateAt(.endOfWeek).date+1.days
        case .month:
            beginDate = gegion.dateAt(.startOfMonth).date
            endDate = gegion.dateAt(.endOfMonth).date
        case .all:
            break
        }
        changeTimeRelay.accept((beginDate, endDate))
    }
    
    func handleSelectOptionButton(_ type: GoodsExportFilterOptionType) {
        salesOptionButton.isSelected = type == .sales
        otherOptionButton.isSelected = type == .other
        allOptionButton.isSelected = type == .all
        
        switch type {
        case .sales:
            changeSalerTypeRelay.accept(.sale)
        case .other:
            changeSalerTypeRelay.accept(.other)
        case .all:
            changeSalerTypeRelay.accept(nil)
        }
    }
}
