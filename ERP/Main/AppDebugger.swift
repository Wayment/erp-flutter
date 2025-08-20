//
//  AppDebugger.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
#if DEBUG
import FLEX
#endif

extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        super.motionEnded(motion, with: event)
        AppDebugger.shared.handleMotionEnded()
    }
}

// 调试工具的使用
public class AppDebugger {

    public static let shared = AppDebugger()
    
#if DEBUG
    var isDebug: Bool = true
#else
    var isDebug: Bool = false
#endif
    
#if TEST
    let isDev: Bool = true
#else
    let isDev: Bool = false
#endif

    public func setupConfig(_ application: UIApplication, launchOptions: [UIApplication.LaunchOptionsKey: Any]?) {
        DDLogDebug("isDev:\(isDev)")
        #if DEBUG
        application.applicationSupportsShakeToEdit = true
        #endif
    }

    func handleMotionEnded() {
        #if DEBUG
        FLEXManager.shared.showExplorer()
        #endif
    }
}
