//
//  ScreenHelper.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit

// MARK: - 屏幕相关
public struct ScreenHelper {
    /// 屏幕高度
    public static let height = UIScreen.main.bounds.height
    /// 屏幕宽度
    public static let width = UIScreen.main.bounds.width
    /// 屏幕的bounds
    public static let bounds = UIScreen.main.bounds
    /// 屏幕的像素比
    public static let scale = UIScreen.main.scale

    public static var minLength: CGFloat {
        return min(UIScreen.main.bounds.width, UIScreen.main.bounds.height)
    }

    //
    public static var maxLength: CGFloat {
        return max(UIScreen.main.bounds.width, UIScreen.main.bounds.height)
    }

    // 是否横屏
    public static var isLandscape: Bool {
        return UIApplication.shared.statusBarOrientation.isLandscape
    }

    /// 状态栏的高度
    public static var statusBarHeight: CGFloat {
        return UIApplication.shared.statusBarFrame.size.height
    }

    /// 导航栏的高度
    public static var navigationBarHeight: CGFloat {
        return 44
    }
    
    /// 导航栏的最大Y值
    public static var navigationBarMaxY: CGFloat {
        return statusBarHeight + 44
    }
    
    /// tabBar的高度
    public static var tabBarHeight: CGFloat {
        return (isiPhoneXSeries ? 83 : 49)
    }

    /// 安全区域底部间隙
    public static var safeBottomMargin: CGFloat {
        return (isiPhoneXSeries ? 34 : 0)
    }
    
    /// UI布局的底部通用间隙
    public static var suitableBottomMargin: CGFloat {
        return (isiPhoneXSeries ? 34 : 10)
    }

    /// 判断 iPhoneX or later 设备
    public static var isiPhoneXSeries: Bool {
        guard let w = UIApplication.shared.delegate?.window, let unwrapedWindow = w else {
            return false
        }

        if unwrapedWindow.safeAreaInsets.left > 0 || unwrapedWindow.safeAreaInsets.bottom > 0 {
            return true
        }
        return false
    }
}
