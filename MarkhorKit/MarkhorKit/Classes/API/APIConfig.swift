//
//  APIConfig.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit
import Moya

public protocol APIParameterProtocol {
    var baseServerUrl: String { get }
    var currentAPIServerModel: APIServerMode { get }
    var headers: [String: String] { get }
    var timeoutIntervalForRequest: TimeInterval { get }
    var pageSize: Int { get }
}

public extension APIParameterProtocol {
    var baseServerUrl: String { "http://localhost:8080" }
    var currentAPIServerModel: APIServerMode { .prod }
    var headers: [String: String] { [:] }
    var timeoutIntervalForRequest: TimeInterval { 60 }
    var pageSize: Int { 20 }
}


public enum APIServerMode: String {
    // 开发服
    case dev
    // 测试服
    case test
    case pre
    // 正式服
    case prod

    var name: String {
        switch self {
        case .dev:
            return "开发服"
        case .test:
            return "测试服"
        case .pre:
            return "预生产"
        case .prod:
            return "生产"
        }
    }
}

public class APIConfigManager {
    
    private struct DefaultParameter: APIParameterProtocol {}
    
    fileprivate static let shared = APIConfigManager()

    fileprivate var parameters: APIParameterProtocol = DefaultParameter()
    
    public static func setup(parameters: APIParameterProtocol) {
        shared.parameters = parameters
    }
}

public class APIConfig {

    public static func currentAPIServerModel() -> APIServerMode {
        return APIConfigManager.shared.parameters.currentAPIServerModel
    }


    public static func baseServerUrl() -> String {
        return APIConfigManager.shared.parameters.baseServerUrl
    }

    public static func buildHeader() -> [String: String] {
        return APIConfigManager.shared.parameters.headers
    }
    
    // 超时
    public static var timeoutIntervalForRequest: TimeInterval {
        return APIConfigManager.shared.parameters.timeoutIntervalForRequest
    }
    
    public static var pageSize: Int {
        return APIConfigManager.shared.parameters.pageSize
    }
}

