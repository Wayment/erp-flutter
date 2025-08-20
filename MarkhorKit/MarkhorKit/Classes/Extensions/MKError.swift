//
//  MKError.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import Foundation
import SwiftyJSON

public enum MKErrorCodeType: Int {
    // 本地自定义的错误码 < 0
    case system = -1000
    // 上传出错
    case uploadFail  = -1001
    // 请求出错
    case requestFail = -1002
    // 下载出错
    case downloadFail = -1003
    // 文件错误
    case invalidFile = -1004
    // 数据错误
    case invalidData = -1005
    // 登录业务
    case loginFail = -1006
    // 内购业务
    case purchaseFial = -1007
    
    // 服务定义的错误码 > 0
    case userTokenInvalid = 401
    
    case requestOften = 429
    
    var defalutToast: String {
        switch self {
        case .uploadFail:
            return "文件上传失败，请稍后重试"
        case .requestFail:
            return "请求失败，请稍后重试"
        case .downloadFail:
            return "文件下载失败，请稍后重试"
        case .userTokenInvalid:
            return "登录过期，请重新登录"
        case .invalidFile:
            return "文件异常"
        case .invalidData:
            return "数据异常"
        default:
            return "服务器出错了"
        }
    }
}

public extension Error {
    var asMKError: MKError {
        if let err = self as? MKError {
            return err
        }
        let err = self as NSError
        return MKError(code: err.code, description: err.localizedDescription)
    }
    
    var toastText: String {
        if let err = self as? MKError {
            return err.expectToast
        }
        return self.localizedDescription
    }
}

public struct MKError: Error, LocalizedError {

    // code为精确错误码
    public let code: Int
    // 描述
    public let description: String
    // 弹框文本
    public let toast: String
    
    public let infoJson: JSON?
    
    public var expectToast: String {
        if code == MKErrorCodeType.userTokenInvalid.rawValue {
            /// 避免401重复toast
            return ""
        }
        if !toast.isEmpty {
            return toast
        }
        if !description.isEmpty {
            return description
        }
        if let errCode = MKErrorCodeType(rawValue: code) {
            return errCode.defalutToast
        }
        return "服务器出错了"
    }
    
    public init(code: Int, description: String = "", toast: String = "", infoJson: JSON? = nil) {
        self.code = code
        self.description = description
        self.toast = toast
        self.infoJson = infoJson
    }
    
    public init(codeType: MKErrorCodeType, description: String = "", toast: String = "") {
        self.init(code: codeType.rawValue, description: description, toast: toast)
    }

}
