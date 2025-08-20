//
//  UIColorExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit

// MARK: - 颜色
public extension UIColor {

    static func hex(_ value: UInt64, alpha: CGFloat = 1.0) -> UIColor {
        return self.init(red: CGFloat((value & 0xFF0000) >> 16) / 255.0,
                         green: CGFloat((value & 0x00FF00) >> 8) / 255.0,
                         blue: CGFloat(value & 0x0000FF) / 255.0,
                         alpha: alpha)
    }

    /// 随机颜色
    static func randomColor() -> UIColor {
        return UIColor.init(red: CGFloat.random(in: 0...1),
                            green: CGFloat.random(in: 0...1),
                            blue: CGFloat.random(in: 0...1),
                            alpha: 1.0)
    }

}
