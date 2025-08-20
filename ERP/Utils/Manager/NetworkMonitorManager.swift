//
//  NetworkMonitorManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import Alamofire

public class NetworkMonitorManager {

    public static let shared = NetworkMonitorManager()

    // 用于app启动时没有网络，启动后恢复网络
    private var isNeedNotificationNetworkReachability: Bool = false

    private let reachabilityManager = NetworkReachabilityManager.init(host: "www.baidu.com")

    public func startNetworkMonitoring() {

        if let manager = reachabilityManager, !manager.isReachable {
            isNeedNotificationNetworkReachability = true
        }

        reachabilityManager?.startListening(onUpdatePerforming: { status in
            DDLogDebug("---------- 网络状态改变:\(status) -----------")
            if self.isNeedNotificationNetworkReachability && (status == .reachable(.cellular) || status == .reachable(.ethernetOrWiFi)) {
                self.isNeedNotificationNetworkReachability = false
                self.handleFirstNetworkReachabilityReabled()
                NotificationCenter.default.post(name: .erp.firstNetworkReachabilityRecover, object: nil)
            }
        })

    }

}

private extension NetworkMonitorManager {
    /// 用于app启动时没有网络，启动后恢复网络，重新初始化的请求
    func handleFirstNetworkReachabilityReabled() {
        RemoteConfigManager.shared.necessaryLoadData()
        RemoteConfigManager.shared.delayLoadData()
    }
}
