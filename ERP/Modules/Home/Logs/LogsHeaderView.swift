//
//  LogsHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import RxRelay

class LogsHeaderView: UIView {
    
    var selectedDate: Date?
    var searchText: String?
    
    let changeDateRelay = PublishRelay<Date?>()
    let searchRelay = PublishRelay<String?>()
    
    private lazy var searchView: GoodsSearchView = {
        let view = GoodsSearchView()
        view.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.searchText = text
            self?.searchRelay.accept(text)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    lazy var dateButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("日期", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_tools_date"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 3)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectDate()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var showDateButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectDate()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()
    
    private lazy var clearButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "filter_time_clear"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.updateCurrentDate(nil)
        }).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()
    
    private lazy var filterStackView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.mk.setTopLine(color: .lineae)
        return view
    }()
    
    private lazy var operateTypeButton: UIButton = {
        let btn = buildFilterButton(title: "操作类型")
        return btn
    }()
    private lazy var moduleOperateButton: UIButton = {
        let btn = buildFilterButton(title: "业务操作")
        return btn
    }()
    private lazy var changeTypeButton: UIButton = {
        let btn = buildFilterButton(title: "变化内容")
        return btn
    }()
    private lazy var operaterButton: UIButton = {
        let btn = buildFilterButton(title: "操作人")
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

private extension LogsHeaderView {
    func setupUI() {
        backgroundColor = .white
        mk.setTopLine(color: .lineae)
        
        addSubview(searchView)
        addSubview(dateButton)
        addSubview(showDateButton)
        addSubview(clearButton)
        addSubview(filterStackView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(5)
            make.left.equalTo(16)
            make.height.equalTo(34)
            make.right.equalTo(-68)
        }
        dateButton.snp.makeConstraints { make in
            make.top.right.equalToSuperview()
            make.size.equalTo(CGSize(width: 68, height: 44))
        }
        filterStackView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(44)
        }
        showDateButton.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.right.equalTo(-24)
            make.height.equalTo(44)
        }
        clearButton.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.right.equalTo(-4)
            make.size.equalTo(CGSize(width: 20, height: 44))
        }
        
        filterStackView.addArrangedSubview(operateTypeButton)
        filterStackView.addArrangedSubview(moduleOperateButton)
        filterStackView.addArrangedSubview(changeTypeButton)
        filterStackView.addArrangedSubview(operaterButton)
        
        filterStackView.isHidden = true
    }
    
    func buildFilterButton(title: String) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(title, for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "filter_tools_more_black"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 3)
        return btn
    }
    
    func handleSelectDate() {
        let datePickView = DatePickerView()
        datePickView.selectDate = selectedDate
        datePickView.maxDate = Date()
        datePickView.resultBlock = {[weak self] (date)  in
            self?.updateCurrentDate(date)
        }
        datePickView.show()
    }
    
    func updateCurrentDate(_ date: Date?) {
        selectedDate = date
        changeDateRelay.accept(date)
        
        if let date {
            dateButton.isHidden = true
            showDateButton.isHidden = false
            clearButton.isHidden = false
            showDateButton.setTitle(date.customDateFormat("yyyy-MM-dd"), for: .normal)
            searchView.snp.updateConstraints { make in
                make.right.equalTo(-104)
            }
        } else {
            dateButton.isHidden = false
            showDateButton.isHidden = true
            clearButton.isHidden = true
            searchView.snp.updateConstraints { make in
                make.right.equalTo(-68)
            }
        }
        layoutIfNeeded()
    }
    
}
