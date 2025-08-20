//
//  CalendarHelper.swift
//  ERP
//
//  Created by wyman on 2025/4/26.
//

import UIKit
import MarkhorKit
import Fastis
import SwiftDate

class CalendarHelper: NSObject {
    
    static func selectRangeDay(_ completion: ((_ fromDate: Date, _ toDate: Date) -> ())? = nil) {
        guard let currentVC = UIViewController.mk.current() else { return }
        var config = FastisConfig.default
        config.calendar.firstWeekday = 2
        config.controller.cancelButtonTitle = "取消"
        config.controller.doneButtonTitle = "完成"
        config.currentValueView.placeholderTextForRanges = ""
        config.currentValueView.format = "M月d号"
        config.currentValueView.clearButtonImage = UIImage(named: "date_range_delete")
        config.currentValueView.textFont = .medium(14)
        config.currentValueView.textColor = .t00
        config.monthHeader.monthFormat = "M月 yyyy年"
        config.dayCell.selectedBackgroundColor = .theme
        config.dayCell.onRangeBackgroundColor = .hex(0x3E7EEC, alpha: 0.1)
        config.dayCell.customSelectionViewCornerRadius = 8
        config.dayCell.dateLabelFont = .medium(14)
        config.dayCell.dateLabelColor = .t18
        config.dayCell.dateLabelUnavailableColor = .tcc
        
        let fastisController = FastisController(mode: .range, config: config)
        fastisController.title = "选择日期区间"
        fastisController.minimumDate = Date(year: 2000, month: 1, day: 1, hour: 0, minute: 0)
        fastisController.maximumDate = Date()
        fastisController.allowToChooseNilDate = false
//        fastisController.shortcuts = [.ltoday, .llastWeek, .llastMonth, .llastYear]
        fastisController.dismissHandler = { action in
            switch action {
            case .done(let newValue):
                if let value = newValue {
                    DDLogDebug("done: \(value)")
                    let fromDate = value.fromDate
                    let toDate = value.toDate
                    DDLogDebug("fromDate:\(fromDate) toDate:\(toDate)")
                    completion?(fromDate, toDate)
                }
            case .cancel:
                DDLogDebug("cancle")
            }
        }
        fastisController.present(above: currentVC)
    }
}

public extension FastisShortcut where Value == FastisRange {

    static var ltoday: FastisShortcut {
        FastisShortcut(name: "今天") { calendar in
            let now = DateInRegion(region: .local)
            return FastisRange(from: now.dateAt(.startOfDay).date, to: now.dateAt(.endOfDay).date)
        }
    }

    static var llastWeek: FastisShortcut {
        FastisShortcut(name: "本周") { calendar in
            let now = DateInRegion(region: .local)
            return FastisRange(from: now.dateAt(.startOfWeek).date+1.days, to: now.dateAt(.endOfWeek).date+1.days)
        }
    }

    static var llastMonth: FastisShortcut {
        FastisShortcut(name: "本月") { calendar in
            let now = DateInRegion(region: .local)
            return FastisRange(from: now.dateAt(.startOfMonth).date, to: now.dateAt(.endOfMonth).date)
        }
    }

    static var llastYear: FastisShortcut {
        FastisShortcut(name: "本年") { calendar in
            let now = DateInRegion(region: .local)
            return FastisRange(from: now.dateAtStartOf(.year).date, to: now.dateAtEndOf(.year).date)
        }
    }
}
