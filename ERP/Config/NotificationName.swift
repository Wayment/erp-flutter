//
//  NotificationName.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation

public extension Notification.Name {
    
    enum erp {
        /// 登录成功
        public static let loginSuccess = Notification.Name("com.laihui.erp.login.success")
        
        /// 退出登录成功
        public static let logoutSuccess = Notification.Name("com.laihui.erp.logout.success")
        
        /// 切换场景
        public static let reloadKeyScene = Notification.Name("com.laihui.erp.keyscene.reload")

        /// app启动无网络再恢复网络的通知
        static let firstNetworkReachabilityRecover = Notification.Name("com.laihui.erp.first.network.reachability.recover")
    }
    
}
