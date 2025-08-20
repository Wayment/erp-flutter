//
//  NumberExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/30.
//

import Foundation

public extension CGFloat {
    /// 根据375宽度比例算出高度
    var scale: CGFloat {
        return (ScreenHelper.minLength * self) / 375.0
    }

}

public extension Double {
    
    func roundTo(places: Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
    
    /// 单位元，没有无意义的零
    func dollorString() -> String {
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        formatter.usesGroupingSeparator = false
        formatter.numberStyle = .decimal
        return formatter.string(from: self as NSNumber) ?? "\(self)"
    }
}

public extension Float {
    /// 单位元，没有无意义的零
    func dollorString() -> String {
        let formatter = NumberFormatter()
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 2
        formatter.usesGroupingSeparator = false
        formatter.numberStyle = .decimal
        return formatter.string(from: self as NSNumber) ?? "\(self)"
    }
}

public extension Int {
    /// 根据375宽度比例算出高度
    var scale: CGFloat {
        return floor(CGFloat(self).scale)
    }
    
    var cgFloat: CGFloat {
        return CGFloat(self)
    }
    
    var double: CGFloat {
        return Double(self)
    }
    
    var brevityString: String {
        if self > 100000000 {
            return String(format: "%.1f亿", Float(self) / 100000000.0)
        } else if self > 10000 {
            return String(format: "%.1f万", Float(self) / 10000.0)
        } else {
            return "\(self)"
        }
    }
    
    /// 单位为分的价钱转换为元的字符串
    var pennyToDollarString: String {
        return String(format: "%.02f", Double(self)/100.0)
    }
}

public extension UInt {
    var timeDescription: String {
        let min = self / 60
        let sec = self % 60
        let minString = String(format: "%02d", min)
        let secString = String(format: "%02d", sec)
        return "\(minString):\(secString)"
    }

    var fileSizeDescription: String {
        if self < 1024 * 1024 { // < 1M
            return String.init(format: "%.2fKB", Double(self) / 1024.0)
        } else if self < 1024 * 1024 * 1024 { // < 1G
            return String.init(format: "%.2fMB", Double(self) / 1024.0 / 1024.0)
        } else if Double(self) / 1024 < 1024 * 1024 * 1024 { // < 1T
            return String.init(format: "%.2fG", Double(self) / 1024.0 / 1024.0 / 1024.0)
        } else {
            return String.init(format: "%.2fT", Double(self) / 1024.0 / 1024.0 / 1024.0 / 1024.0)
        }
    }
}

public extension TimeInterval {
    var timeDescription: String {
        return UInt(ceil(self)).timeDescription
    }
    
    var since1970date: Date {
        return Date(timeIntervalSince1970: self)
    }
}

public extension CGSize {
    //  给最大值的宽高，返回最大的原宽比不变的size
    func aspectFitSize(_ maxSize: CGSize) -> CGSize {
        let maxWidth = maxSize.width
        let maxHeight = maxSize.height
        var newW: CGFloat = 0
        var newH: CGFloat = 0
        // 长宽比 比 显示区域大
        if (self.height / self.width) > (maxHeight / maxWidth) {
            newH = maxHeight
            newW = ceil(newH / self.height * self.width)
        } else {
            newW = maxWidth
            newH = ceil(newW / self.width * self.height)
        }
        return CGSize(width: newW, height: newH)
    }
}

public extension CGPoint {
    func toScale(_ scale: CGFloat) -> CGPoint {
        return CGPoint(x: x * scale, y: y * scale)
    }
}

public extension CGRect {
    var area: CGFloat {
        return width * height
    }
    var centerPoint: CGPoint {
        return CGPoint(x: origin.x+width*0.5, y: origin.y+height*0.5)
    }
}
