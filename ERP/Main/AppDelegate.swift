//
//  AppDelegate.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    var delegatConfig: AppDelegateConfig?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        delegatConfig = AppDelegateConfig()
        delegatConfig?.setup(application, launchOptions: launchOptions)
        
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.makeKeyAndVisible()
        
        sleep(2)
        delegatConfig?.reloadKeyScene()
        
        return true
    }


}

