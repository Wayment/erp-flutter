//
//  ERPAPIConfig.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import CocoaLumberjack


public struct ERPAPIConfig {
    
    static var defalut = ERPAPIConfig()
    
    fileprivate var _serverModel: APIServerMode = .prod
    
    public static func setup() {
        if AppDebugger.shared.isDev {
            defalut._serverModel = devServerType
        }
        APIConfigManager.setup(parameters: defalut)
    }
    
    /// 支持多个app路由
    fileprivate var _baseServerUrl: String {
        switch currentAPIServerModel {
        case .dev:
            return "http://192.168.2.16:8123"
        case .test:
            return "http://192.168.2.16:8123"
        case .pre:
            return "http://terp.laihuies.com/api"
        case .prod:
            return "https://erp.laihuies.com/api"
        }
    }
    
    /// H5页面拼接
    var webServerUrl: String {
        switch currentAPIServerModel {
        case .dev:
            return "http://192.168.1.120:81/village"
        case .test:
            return "http://xpj43mc.signalpha.cn/h5"
        case .pre:
            return "http://xpj43mc.signalpha.cn/h5"
        case .prod:
            return "https://wap.maizutech.com/village"
        }
    }
    
}

extension ERPAPIConfig: APIParameterProtocol{
    
    /// 默认路由
    public var baseServerUrl: String {
        return "\(_baseServerUrl)"
    }
    
    public var currentAPIServerModel: APIServerMode {
        return _serverModel
    }
    
    public var headers: [String: String] {
        var defaultHeaders = [String: String]()
        if let loginInfo = UserManager.shared.loginInfo {
            defaultHeaders["Authorization"] = loginInfo.token
        }
        return defaultHeaders
    }
    
    public var timeoutIntervalForRequest: TimeInterval {
        15
    }
    
    public var pageSize: Int {
        return 20
    }
}


extension ERPAPIConfig {
    
    static var devServerType: APIServerMode {
        get {
            if let value = UserDefaults.standard.string(forKey: "devEnvironmentType"),
                let mode = APIServerMode(rawValue: value) {
                return mode
            }
            return .test
        }
        set {
            UserDefaults.standard.setValue(newValue.rawValue, forKey: "devEnvironmentType")
        }
    }
    
    static func showServerPicker() {
        let serverList = APIServerMode.allCases
        var nameList = serverList.map({ $0.name })
        if let currentIndex = serverList.firstIndex(where: { $0 == devServerType }) {
            nameList[currentIndex] = "\(nameList[currentIndex])（当前）"
        }
        ToastManager.showOptionsSheetView(title: "切换服务器环境", optionList: nameList) { index in
            devServerType = serverList[index]
            exit(0)
        }
    }
}
