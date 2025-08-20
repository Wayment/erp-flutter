//
//  AppearanceHelper.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit


// MARK: - 字体
public extension UIFont {

    static func regular(_ size: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: .regular)
    }

    static func medium(_ size: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: .medium) // return UIFont(name: "Roboto-Medium", size: size)!
    }

    static func bold(_ size: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: .bold)// return UIFont(name: "Roboto-Bold", size: size)!
    }
    
    static func semibold(_ size: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: .semibold)
    }
    
    static func heavy(_ size: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: size, weight: .heavy)
    }


    // 等宽数字
    static func digitRegular(ofSize fontSize: CGFloat) -> UIFont {
        return UIFont.monospacedDigitSystemFont(ofSize: fontSize, weight: .regular)
    }

    static func digitMedium(ofSize fontSize: CGFloat) -> UIFont {
        return UIFont.monospacedDigitSystemFont(ofSize: fontSize, weight: .medium)
    }

}

