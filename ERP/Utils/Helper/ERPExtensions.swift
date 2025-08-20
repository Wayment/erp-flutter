//
//  ERPExtensions.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

public struct ERPWrapper<Base> {
    public let base: Base
    public init(_ base: Base) {
        self.base = base
    }
}

public protocol ERPCompatible: AnyObject { }

extension ERPCompatible {
    public var erp: ERPWrapper<Self> {
        get { ERPWrapper(self) }
        set { }
    }

    public static var erp: ERPWrapper<Self>.Type {
        get { ERPWrapper<Self>.self }
        set { }
    }
}

extension UIView: ERPCompatible { }
extension UIImage: ERPCompatible { }
extension UIViewController: ERPCompatible { }


public protocol ERPCompatibleValue { }

extension ERPCompatibleValue {
    public var erp: ERPWrapper<Self> {
        get { ERPWrapper(self) }
        set { }
    }
}

extension Array: ERPCompatibleValue { }
extension String: ERPCompatibleValue { }
extension Date: ERPCompatibleValue { }


extension ERPWrapper where Base == Date {
    
    func fullDateString() -> String {
        return base.customDateFormat("yyyy-MM-dd HH:mm:ss")
    }
    
}


extension ERPWrapper where Base == String {
    
    ///时间
    func fullDate(_ dateFormat: String = "yyyy-MM-dd HH:mm:ss") -> Date? {
        let format = DateFormatter()
        format.dateFormat = dateFormat
        let date = format.date(from: base)
        return date
    }
    
    /// 后台字典类型的字典显示标签
    func commonDataLabel(_ ofType: CommonDataDictType) -> String? {
        guard base.count > 0 else { return nil }
        let dict = CommonDataManager.shared.getDictTypeValue(type: ofType)
        return dict[base]?.dictLabel
    }
    
    var samelImageUrl: String {
        return "\(base)?x-oss-process=style/smale"
    }
    
}
