//
//  GoodsListFullFilterTimeViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit
import SwiftDate

enum GoodsListFullFilterTimeType: Int {
    case none    = 0
    case day     = 1
    case week    = 2
    case month   = 3
}

class GoodsListFullFilterTimeViewCell: GoodsListFullFilterBaseViewCell {
    
    var beginDate: Date? {
        didSet {
            if let beginDate {
                beginClearButton.isHidden = false
                beginTextLabel.text = beginDate.customDateFormat("yyyy-MM-dd")
                beginTextLabel.isEnabled = true
            } else {
                beginClearButton.isHidden = true
                beginTextLabel.text = "选择开始时间"
                beginTextLabel.isEnabled = false
            }
        }
    }
    
    var endDate: Date? {
        didSet {
            if let endDate {
                endClearButton.isHidden = false
                endTextLabel.text = endDate.customDateFormat("yyyy-MM-dd")
                endTextLabel.isEnabled = true
            } else {
                endClearButton.isHidden = true
                endTextLabel.text = "选择结束时间"
                endTextLabel.isEnabled = false
            }
        }
    }
    
    var isHiddenSectionButton: Bool = false {
        didSet {
            btnStackView.isHidden = isHiddenSectionButton
        }
    }
    
    private lazy var btnStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 6)
        return view
    }()
    
    private lazy var dayButton: UIButton = {
        let btn = OptionSelectedButton()
        btn.setTitle("今天", for: .normal)
        btn.tag = GoodsListFullFilterTimeType.day.rawValue
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelcteTimeType(.day)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var weakButton: UIButton = {
        let btn = OptionSelectedButton()
        btn.setTitle("本周", for: .normal)
        btn.tag = GoodsListFullFilterTimeType.week.rawValue
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelcteTimeType(.week)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var monthButton: UIButton = {
        let btn = OptionSelectedButton()
        btn.setTitle("本月", for: .normal)
        btn.tag = GoodsListFullFilterTimeType.month.rawValue
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelcteTimeType(.month)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var beginTextLabel: UILabel = {
        let view = UILabel()
        view.font = .regular(12)
        view.textColor = .t11
        view.text = "选择开始时间"
        view.isEnabled = false
        view.textAlignment = .center
        view.backgroundColor = .tf9
        view.layer.cornerRadius = 4
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.tcc.cgColor
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectBeginTime()
        }
        return view
    }()
    
    private lazy var endTextLabel: UILabel = {
        let view = UILabel()
        view.font = .regular(12)
        view.textColor = .t11
        view.text = "选择结束时间"
        view.isEnabled = false
        view.textAlignment = .center
        view.backgroundColor = .tf9
        view.layer.cornerRadius = 4
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.tcc.cgColor
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectEndTime()
        }
        return view
    }()
    
    private lazy var beginClearButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "filter_time_clear"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.beginDate = nil
            self?.handleSelcteTimeType(.none)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var endClearButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "filter_time_clear"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.endDate = nil
            self?.handleSelcteTimeType(.none)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var lineView: UIView = {
        let view = UIView()
        view.backgroundColor = .t18
        return view
    }()
    
    override init(filterType: GoodsListFullFilterType) {
        super.init(filterType: filterType)
        setupUI()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func clearSelected() {
        super.clearSelected()
        beginDate = nil
        endDate = nil
        handleSelcteTimeType(.none)
    }
    
    func handleSelcteTimeType(_ type: GoodsListFullFilterTimeType) {
        dayButton.isSelected = type.rawValue == dayButton.tag
        weakButton.isSelected = type.rawValue == weakButton.tag
        monthButton.isSelected = type.rawValue == monthButton.tag
        
        let gegion = DateInRegion(region: .local)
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
        default:
            break
        }
    }
}

private extension GoodsListFullFilterTimeViewCell {
    func setupUI() {
        backgroundColor = .clear
        mk.setConstraintSize(CGSize(width: 300, height: 78))

        addSubview(btnStackView)
        btnStackView.snp.makeConstraints { make in
            make.top.equalTo(14)
            make.right.equalTo(-12)
            make.height.equalTo(23)
            make.width.equalTo(40*3+6*2)
        }
        btnStackView.addArrangedSubview(dayButton)
        btnStackView.addArrangedSubview(weakButton)
        btnStackView.addArrangedSubview(monthButton)
        
        addSubview(beginTextLabel)
        addSubview(endTextLabel)
        addSubview(lineView)
        beginTextLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(10)
            make.left.equalTo(12)
            make.size.equalTo(CGSize(width: 126, height: 26))
        }
        endTextLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(10)
            make.right.equalTo(-12)
            make.size.equalTo(CGSize(width: 126, height: 26))
        }
        lineView.snp.makeConstraints { make in
            make.centerY.equalTo(beginTextLabel)
            make.centerX.equalToSuperview()
            make.size.equalTo(CGSize(width: 10, height: 1))
        }
        
        beginTextLabel.addSubview(beginClearButton)
        endTextLabel.addSubview(endClearButton)
        beginClearButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(26)
        }
        endClearButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(26)
        }
    }
    
    func handleSelectBeginTime() {
        let datePickView = DatePickerView()
        datePickView.isEnableRangeDay = true
        datePickView.maxDate = endDate
        datePickView.selectDate = beginDate
        datePickView.resultBlock = {[weak self] (date)  in
            self?.beginDate = date
            self?.handleSelcteTimeType(.none)
        }
        datePickView.resultRangeBlock = {[weak self] (beginDate, endDate) in
            self?.beginDate = beginDate
            self?.endDate = endDate
            self?.handleSelcteTimeType(.none)
        }
        datePickView.show()
    }
    
    func handleSelectEndTime() {
        let datePickView = DatePickerView()
        datePickView.isEnableRangeDay = true
        datePickView.maxDate = endDate
        datePickView.minDate = beginDate
        datePickView.selectDate = endDate
        datePickView.resultBlock = {[weak self] (date)  in
            self?.endDate = date
            self?.handleSelcteTimeType(.none)
        }
        datePickView.resultRangeBlock = {[weak self] (beginDate, endDate) in
            self?.beginDate = beginDate
            self?.endDate = endDate
            self?.handleSelcteTimeType(.none)
        }
        datePickView.show()
    }

}
