//
//  DatePickerView.swift
//  ERP
//
//  Created by wyman on 2025/4/26.
//

import UIKit
import MarkhorKit
import SwiftDate

typealias DatePickerResultBlock = ((_ date: Date) -> ())
typealias DatePickerResultRangeBlock = ((_ startDate: Date, _ endDate: Date) -> ())

class DatePickerView: SheetViewController {
    
    var minDate: Date?
    var maxDate: Date?
    var selectDate: Date?
    
    var resultBlock: DatePickerResultBlock?
    var resultRangeBlock: DatePickerResultRangeBlock?
    
    var isEnableRangeDay: Bool = false
    
    private lazy var minRegionDate: DateInRegion = {
        return DateInRegion(minDate ?? Date.distantPast, region: .local)
    }()
    private lazy var maxRegionDate: DateInRegion = {
        return DateInRegion(maxDate ?? Date.distantFuture, region: .local)
    }()
    private lazy var selectRegionDate: DateInRegion = {
        return DateInRegion(selectDate ?? Date(), region: .local)
    }()


    private var yearList: [Int] = []
    private var monthList: [Int] = []
    private var dayList: [Int] = []
    
    private var yeadIndex: Int = 0
    private var monthIndex: Int = 0
    private var dayIndex: Int = 0
    
    private lazy var topView: DatePickerTopToolsView = {
        let view = DatePickerTopToolsView()
        view.cancleBlock = {[weak self] in
            self?.customDismiss()
        }
        view.confirmBlock = {[weak self] in
            self?.handleConfirm()
        }
        view.calendarBlock = {[weak self] in
            self?.handleCalendar()
        }
        view.calendarButton.isHidden = !isEnableRangeDay
        return view
    }()

    private lazy var pickerView: UIPickerView = {
        let view = UIPickerView()
        view.dataSource = self
        view.delegate = self
        return view
    }()
    
    override func viewDidLoad() {
        contentHeight = 220+ScreenHelper.safeBottomMargin
        super.viewDidLoad()
        setupUI()
        buildData()
    }
    
    static func showDatePicker() {
        let pickerView = DatePickerView()
        pickerView.minDate = Date()-5.years
        pickerView.maxDate = Date()+3.years
        pickerView.isEnableRangeDay = true
        pickerView.customBottomPresent()
    }

    func show() {
        customBottomShow()
    }
}

private extension DatePickerView {
    
    func setupUI() {
        topView.frame = CGRect(x: 0, y: 0, width: ScreenHelper.minLength, height: 44)
        pickerView.frame = contentView.bounds.inset(by: UIEdgeInsets(top: 44, left: 12, bottom: ScreenHelper.safeBottomMargin, right: 12))
        contentView.addSubview(topView)
        contentView.addSubview(pickerView)
    }
    
    func handleCalendar() {
        customDismiss {
            CalendarHelper.selectRangeDay { fromDate, toDate in
                self.resultRangeBlock?(fromDate, toDate)
            }
        }
    }
    
    func handleConfirm() {
        let year = yearList[yeadIndex]
        let month = monthList[monthIndex]
        let day = dayList[dayIndex]
        DDLogDebug("year:\(year) month:\(month) day:\(day)")
        if isEnableRangeDay && day < 1 {
            let selectedDate = DateInRegion(year: year, month: month, day: 1, region: .local)
            let startDate = selectedDate.dateAtStartOf(.month).date
            let endDate = selectedDate.dateAtEndOf(.month).date
            DDLogDebug("startDate:\(startDate.customDateFormat()) endDate:\(endDate.customDateFormat())")
            resultRangeBlock?(startDate, endDate)
        } else {
            let selectedDate = DateInRegion(year: year, month: month, day: day, region: .local).date
            DDLogDebug("selected date:\(selectedDate.customDateFormat())")
            resultBlock?(selectedDate)
        }
        customDismiss()
    }
    
    func buildData() {
        yearList = []
        for i in minRegionDate.year...maxRegionDate.year {
            yearList.append(i)
        }
        if let yearRow = yearList.firstIndex(where: { $0 == selectRegionDate.year }) {
            yeadIndex = yearRow
            monthList = getMonthList(yearList[yearRow])
            
            monthIndex = 0
            if let firstMonthRow = monthList.firstIndex(where: { $0 == selectRegionDate.month }) {
                monthIndex = firstMonthRow
            }
            dayList = getDayList(yearList[yearRow], month: monthList[monthIndex])
            
            dayIndex = 0
            if let dayRow = dayList.firstIndex(where: { $0 == selectRegionDate.day }) {
                dayIndex = dayRow
            }
        }
        pickerView.reloadAllComponents()
        pickerView.selectRow(yeadIndex, inComponent: 0, animated: false)
        pickerView.selectRow(monthIndex, inComponent: 1, animated: false)
        pickerView.selectRow(dayIndex, inComponent: 2, animated: false)
    }
    
    func getMonthList(_ year: Int) -> [Int] {
        var monList: [Int] = []
        var startMonth = 1
        var endMonth = 12
        if year == minRegionDate.year {
            startMonth = minRegionDate.month
        }
        if year == maxRegionDate.year {
            endMonth = maxRegionDate.month
        }
        for i in startMonth...endMonth {
            monList.append(i)
        }
        return monList
    }
    
    func getDayList(_ year: Int, month: Int) -> [Int] {
        var dayList:[Int] = []
        var startDay = 1
        var endDay = DateInRegion(year: year, month: month, day: 1).monthDays
        if year == minRegionDate.year && month == minRegionDate.month {
            startDay = minRegionDate.day
        }
        if year == maxRegionDate.year && month == maxRegionDate.month {
            endDay = maxRegionDate.day
        }
        for i in startDay...endDay {
            dayList.append(i)
        }
        if isEnableRangeDay {
            dayList.insert(0, at: 0)
        }
        return dayList
    }
}

extension DatePickerView: UIPickerViewDataSource, UIPickerViewDelegate {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 3
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if component == 0 {
            return yearList.count
        } else if component == 1 {
            return monthList.count
        } else if component == 2 {
            return dayList.count
        }
        return 0
    }
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        
        let label: UILabel
        if let lastLabel = view as? UILabel {
            label = lastLabel
        } else {
            label = UILabel()
            label.textAlignment = .center
            label.font = .regular(20)
            label.textColor = .hex(0x3C3C43)
        }
        label.text = self.pickerView(pickerView, titleForRow: row, forComponent: component)
        return label
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if component == 0 {
            return "\(yearList[row])年"
        } else if component == 1 {
            return "\(monthList[row])月"
        } else if component == 2 {
            if dayList[row] > 0 {
                return "\(dayList[row])日"
            } else {
                return "不限制"
            }
        }
        return nil
    }
    
    func pickerView(_ pickerView: UIPickerView, widthForComponent component: Int) -> CGFloat {
        if component == 0 {
            return 120
        } else if component == 1 {
            return 60
        } else {
            return 80
        }
        
    }
    
    func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
        return 36
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if component == 0 {
            yeadIndex = row
            monthList = getMonthList(yearList[yeadIndex])
            monthIndex = min(monthIndex, monthList.count-1)
            dayList = getDayList(yearList[yeadIndex], month: monthList[monthIndex])
            dayIndex = min(dayIndex, dayList.count-1)
            pickerView.reloadComponent(1)
            pickerView.reloadComponent(2)
        } else if component == 1 {
            monthIndex = row
            dayList = getDayList(yearList[yeadIndex], month: monthList[monthIndex])
            dayIndex = min(dayIndex, dayList.count-1)
            pickerView.reloadComponent(2)
        } else if component == 2 {
            dayIndex = row
        }
        DDLogDebug("didSelectRow component:\(component) row:\(row)")
        DDLogDebug("yeadIndex:\(yeadIndex) monthIndex:\(monthIndex) dayIndex:\(dayIndex)")
    }
}



fileprivate class DatePickerTopToolsView: UIView {
    
    var cancleBlock: (() -> ())?
    var confirmBlock: (() -> ())?
    var calendarBlock: (() -> ())?
    
    lazy var cancleButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("取消", for: .normal)
        btn.setTitleColor(.hex(0xA9A9A9), for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.cancleBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    lazy var confirmButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("完成", for: .normal)
        btn.setTitleColor(.hex(0x3E7EEC), for: .normal)
        btn.titleLabel?.font = .medium(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.confirmBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    lazy var calendarButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("日历筛选", for: .normal)
        btn.setTitleColor(.hex(0x3E7EEC), for: .normal)
        btn.titleLabel?.font = .medium(14)
        btn.isHidden = true
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.calendarBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        addSubview(cancleButton)
        addSubview(confirmButton)
        addSubview(calendarButton)
        cancleButton.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
            make.size.equalTo(CGSize(width: 60, height: 44))
        }
        confirmButton.snp.makeConstraints { make in
            make.top.right.equalToSuperview()
            make.size.equalTo(CGSize(width: 60, height: 44))
        }
        calendarButton.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(CGSize(width: 60, height: 44))
        }

    }
}

