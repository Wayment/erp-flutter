//
//  APIRequest.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import Foundation
import Moya

public enum RequestMethod {
    case get
    case post
    case put
    case patch
    case delete
    case upload
}

//默认自动匹配，兼容post请求的URLEncoding方式
public enum ParametersEncoding {
    case Auto
    case URLEncoding
    case JSONEncoding
}

public struct MKRequest {

    public var method: RequestMethod
    public var baseURL: String = APIConfig.baseServerUrl()
    public var path: String
    public var parameters: [String: Any]
    public var encoding: ParametersEncoding = .Auto
    public var headers: [String: String]?

    // upload参数
    public var isUpload: Bool = false
    public var fileName: String?
    public var fileData: Data?
    
    // 重试次数
    internal var customRetryCount: Int = 0
    // 自定义重试次数 默认为0，不重试
    public var maxCustomRetryCount: Int = 0
    // 随机延迟秒数区间 2秒-6秒
    public var customRetryDelayRangeSecond: ClosedRange<Int> = 2...6

    public init(method: RequestMethod = .get, path: String, parameters: [String: Any]?, headers: [String: String]? = APIConfig.buildHeader()) {
        self.method = method
        self.path = path
        self.parameters = parameters ?? [:]
        self.headers = headers
    }

    // Data上传构造 uploadFile：（data, image, fileUrl, filePath）
    public init(uploadFile: Any, fileName: String, path: String, parameters: [String: String]?, headers: [String: String]? = APIConfig.buildHeader()) {
        self.path = path
        self.parameters = parameters ?? [String: String]()
        self.fileName = fileName
        self.headers = headers
        self.method = .upload
        self.isUpload = true

        if let data = uploadFile as? Data {
            fileData = data
        } else if let image = uploadFile as? UIImage {
            if let data = image.jpegData(compressionQuality: 0.8) {
                fileData = data
            }
        } else if let fileUrl = uploadFile as? URL {
            if let data = try? Data(contentsOf: fileUrl) {
                fileData = data
            }
        } else if let filePath = uploadFile as? String {
            if let data = try? Data(contentsOf: filePath.toFileUrl) {
                fileData = data
            }
        }
    }

    var isInValidParameters: Bool {
        if !isUpload {
            return false
        }
        if fileData != nil {
            return false
        }
        return true
    }
}

public struct MKTarget: TargetType {

    init(request: MKRequest) {
        self.request = request
    }

    public var request: MKRequest

    public var baseURL: URL {
        let askUrl = URL(string: request.baseURL)!
        return askUrl
    }

    public var path: String {
        return request.path
    }

    public var method: Moya.Method {
        switch request.method {
        case .get:
            return .get
        case .post:
            return .post
        case .put:
            return .put
        case .patch:
            return .patch
        case .delete:
            return .delete
        case .upload:
            return .post
        }
    }

    public var sampleData: Data {
        return Data()
    }

    public var task: Task {
        guard request.encoding == .Auto else {
            if request.encoding == .JSONEncoding {
                return .requestParameters(parameters: request.parameters, encoding: JSONEncoding.default)
            } else {
                return .requestParameters(parameters: request.parameters, encoding: URLEncoding.default)
            }
        }
        // 自动匹配
        switch request.method {
        case .post, .put, .patch, .delete:
            return .requestParameters(parameters: request.parameters, encoding: JSONEncoding.default)
        case .upload:
            var multipart: [MultipartFormData] = []
            if let data: Data = request.fileData, let fileName: String = request.fileName {
                multipart.append(MultipartFormData(provider: .data(data), name: "file", fileName: fileName))
            }
            for (key, val) in request.parameters {
                if let valStr = val as? String, let data = valStr.data(using: .utf8) {
                    multipart.append(MultipartFormData(provider: .data(data), name: key))
                }
            }
            return .uploadMultipart(multipart)
        default:
            return .requestParameters(parameters: request.parameters, encoding: URLEncoding.default)
        }
    }

    public var headers: [String: String]? {
        return request.headers
    }

    // 自定义判断状态码
    public var validationType: ValidationType {
        return .none
    }

}

