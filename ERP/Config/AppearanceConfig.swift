//
//  AppearanceConfig.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

public struct AppearanceConfig {
    
    /// 全局风格
    public static func setup() {
        if #available(iOS 15.0, *) {
            UITableView.appearance().sectionHeaderTopPadding = 0
        }
        UIScrollView.appearance().contentInsetAdjustmentBehavior = .never
    }
    
    public static let imageHolder = {
        let backView = UIImageView(image: UIImage(named: "common_image_holder"))
        backView.frame = CGRect(x: 0, y: 0, width: 180, height: 180)
        backView.backgroundColor = .hex(0xEFEFEF)
        backView.contentMode = .center
        return backView.mk.screenshot
    }()

    public static var backImage: UIImage? = {
        return UIImage(named: "navigation_bar_back_black")
    }()
    
    public static var avatarImageHolder: UIImage? = UIImage(named: "avatar_holder")
}

// MARK: - 颜色
public extension UIColor {
    
    /// 主题色
    static let theme = UIColor.hex(0x3E7EEC)
    
    /// 主背景色
    static let mainBackground = UIColor.hex(0xF4F8FB)
    
    /// 主红色
    static let mainRed = UIColor.hex(0xFF2D19)

    /// 文字
    static let t00 = UIColor.hex(0x000000)
    static let t11 = UIColor.hex(0x111111)
    static let t18 = UIColor.hex(0x181818)
    static let t44 = UIColor.hex(0x444444)
    static let t7f = UIColor.hex(0x7F7F7F)
    static let t81 = UIColor.hex(0x818181)
    static let t9c = UIColor.hex(0x9C9FA8)
    static let t85 = UIColor.hex(0x858585)
    static let t99 = UIColor.hex(0x999999)
    static let ta9 = UIColor.hex(0xA9A9A9)
    static let tcc = UIColor.hex(0xCCCCCC)
    static let td4 = UIColor.hex(0xD4D4D4)
    static let tf6 = UIColor.hex(0xF62A2A)
    static let tf9 = UIColor.hex(0xF9F9F9)
    

    /// 横线
    static let lineae = UIColor.hex(0xF5F5F5)
    
}


extension AppearanceConfig {
    // 导航栏设置
    static func configNavigationBar(navigationBar: UINavigationBar) {
        let navigationBackColor = UIColor.white
        
        var textAttributes: [NSAttributedString.Key: Any] = [:]
        textAttributes[.foregroundColor] = UIColor.t00
        textAttributes[.font] = UIFont.medium(18)
        navigationBar.titleTextAttributes = textAttributes

        navigationBar.isTranslucent = true
        navigationBar.barTintColor = navigationBackColor
        navigationBar.setBackgroundImage(UIImage(color: navigationBackColor), for: .any, barMetrics: .compact)
        navigationBar.shadowImage = UIImage()

        navigationBar.tintColor = .t00
//        navigationBar.barStyle = .black
        
        UINavigationBar.appearance().barTintColor = .white
    }
}

