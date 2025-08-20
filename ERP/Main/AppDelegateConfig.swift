//
//  AppDelegateConfig.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import SwiftyUserDefaults
import IQKeyboardManager

class AppDelegateConfig: NSObject {
    
    /// 启动配置
    @MainActor
    func setup(_ application: UIApplication, launchOptions: [UIApplication.LaunchOptionsKey: Any]?) {
        setupObserver()
        setupKeyBoard()
        AppearanceConfig.setup()
        ERPAPIConfig.setup()
        
        LoggerManager.shared.setup()
        AppDebugger.shared.setupConfig(application, launchOptions: launchOptions)
        setupBugly()

        RemoteConfigManager.shared.necessaryLoadData()
        MKGlobalAsync(after: 2.0) {
            self.delayConfig(launchOptions)
        }
    }
    
    func setupObserver() {
        NotificationCenter.default.rx.notification(.erp.reloadKeyScene).subscribe(onNext: { _ in
            self.reloadKeyScene()
        }).disposed(by: rx.disposeBag)
        
        NotificationCenter.default.rx.notification(MKCloud.userTokenInvalidNotification).subscribe(onNext: { _ in
            if UserManager.shared.isLogin {
                UserManager.shared.logout()
                self.reloadKeyScene()
            }
        }).disposed(by: rx.disposeBag)
    }
    
    /// 配置键盘
    @MainActor
     func setupKeyBoard() {
         IQKeyboardManager.shared().isEnabled = true
         IQKeyboardManager.shared().toolbarDoneBarButtonItemText = "完成"
         IQKeyboardManager.shared().shouldResignOnTouchOutside = true
         IQKeyboardManager.shared().resignFirstResponderGesture.cancelsTouchesInView = false
     }
    
    func setupBugly() {
//        guard !AppDebugger.shared.isDebug else { return }
//        let config = BuglyConfig()
//        config.reportLogLevel = .warn
//        Bugly.start(withAppId: APPKeyConfig.Bugly.AppId, config: config)
//        if let loinInfo = UserManager.shared.loginInfo {
//            Bugly.setUserValue(loinInfo.user_id, forKey: "userId")
//            Bugly.setUserValue(loinInfo.account, forKey: "mobile")
//        }
    }
    
    func reloadKeyScene() {
        guard let keyWindow = UIApplication.mk.delegateWindow() else { return }
        
        guard UserManager.shared.isLogin else {
            let vc = BaseNavigationController(rootViewController: LoginViewController())
            AppearanceConfig.configNavigationBar(navigationBar: vc.navigationBar)
            keyWindow.rootViewController = vc
            return
        }
        keyWindow.rootViewController = MainTabBarController()
    }
    
    
    /// 可延迟的配置
    func delayConfig(_ launchOptions: [UIApplication.LaunchOptionsKey: Any]?) {
        RemoteConfigManager.shared.delayLoadData()
    }
    
}
