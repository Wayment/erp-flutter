//
//  DateExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/25.
//

import Foundation

// MARK: - Properties
public extension Date {

    /// SwifterSwift: User’s current calendar.
    var calendar: Calendar {
        return Calendar(identifier: Calendar.current.identifier) // Workaround to segfault on corelibs foundation https://bugs.swift.org/browse/SR-10147
    }
    
    func startOfDay(_ calendar: Calendar = Calendar.current) -> Date {
        calendar.date(bySettingHour: 0, minute: 0, second: 0, of: self)!
    }

    func endOfDay(_ calendar: Calendar = Calendar.current) -> Date {
        calendar.date(bySettingHour: 23, minute: 59, second: 59, of: self)!
    }


    var isInFuture: Bool {
        return self > Date()
    }

    var isInPast: Bool {
        return self < Date()
    }

    var isInToday: Bool {
        return calendar.isDateInToday(self)
    }

    var isInYesterday: Bool {
        return calendar.isDateInYesterday(self)
    }

    var isInTomorrow: Bool {
        return calendar.isDateInTomorrow(self)
    }

    /// 判断是否今年
    var isThisYear: Bool {
        let nowDate = Date()
        let yearCompareResult = Calendar.current.compare(self, to: nowDate, toGranularity: Calendar.Component.year)
        return yearCompareResult == .orderedSame
    }

    /// 获取当前 秒级 时间戳 - 10位
    var timeStamp: String {
        let timeInterval: TimeInterval = self.timeIntervalSince1970
        let timeStamp = Int(timeInterval)
        return "\(timeStamp)"
    }

    /// 获取当前 毫秒级 时间戳 - 13位
    var milliStamp: String {
        let timeInterval: TimeInterval = self.timeIntervalSince1970
        let millisecond = CLongLong(round(timeInterval*1000))
        return "\(millisecond)"
    }

    // 返回指定格式时间字符串
    func customDateFormat(_ dateFormat: String = "yyyy.MM.dd HH:mm") -> String {
        let format = DateFormatter()
        format.dateFormat = dateFormat
        let dateString = format.string(from: self)
        return dateString
    }

    func uniqueFileName(_ extensionName: String) -> String {
        return customDateFormat("yyyyMMddHHmmssSSS") + "." + extensionName
    }

}
