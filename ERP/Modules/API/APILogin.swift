//
//  APILogin.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 登录
class APILogin {
    
    /// 发送登录验证码
    static func smsSendLogin(_ mobile: String) -> Single<JSON> {
        var params = [String: Any]()
        params["mobile"] = mobile
        let path = "/api/common/sendLoginCode"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.jsonRequest(request)
    }
    
    /// 手机号验证码登录
    static func smsLogin(_ mobile: String, smsCode: String) -> Single<LoginModel> {
        var params = [String: Any]()
        params["mobile"] = mobile
        params["code"] = smsCode
        params["loginSource"] = 2
        let path = "/api/common/loginByCode"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 账户密码登录
    static func passwordLogin(username: String, passsword: String) -> Single<LoginModel> {
        var params = [String: Any]()
        params["username"] = username
        params["password"] = passsword
        /// 登录来源,1=后台，2=ios，3=安卓，4=小程序
        params["loginSource"] = 2
        let path = "/api/common/login"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 找回密码获取短信验证码
    static func smsSendForgottenPwd(_ mobile: String) -> Single<JSON> {
        var params = [String: Any]()
        params["mobile"] = mobile
        let path = "/common/sendForgottenPwd"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.jsonRequest(request)
    }
    
    /// 找回密码
    static func retrievePassword(_ mobile: String, smsCode: String, password: String) -> Single<Any> {
        var params = [String: Any]()
        params["mobile"] = mobile
        params["code"] = smsCode
        params["password"] = password
        let path = "/api/common/retrievePassword"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改密码
    static func updatePassword(_ oldPassword: String, newPassword: String) -> Single<Any> {
        var params = [String: Any]()
        params["oldPassword"] = oldPassword
        params["newPassword"] = newPassword
        let path = "/system/user/profile/updatePwd"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
}
