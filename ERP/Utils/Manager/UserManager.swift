//
//  UserManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import SwiftyUserDefaults

class UserManager {
    
    static let shared = UserManager()
    
    private(set) var _memoryLoginInfo: LoginModel?

    ///  登录信息 - 登录成功调用
    var loginInfo: LoginModel? {
        get {
            if let _info = _memoryLoginInfo {
                return _info
            }
            guard let model = readCacheLoginInfo() else {
                return nil
            }
            _memoryLoginInfo = model
            return model
        }

        set {
            _memoryLoginInfo = newValue
            guard let _info = newValue else {
                Defaults[\.loginInfoJson] = nil
                return
            }
            guard _info.token.count > 0 else {
                // 未完成登录(未有logintoken) -> 不执行本地存储
                return
            }
            if Defaults[\.loginInfoJson] == nil {
                /// 完成登录
                finishLoginSuccess(_info.token)
            }
            MKGlobalAsync {
                self.saveCacheLoginInfo(_info)
            }
        }
    }
    
    /// 是否登录
    var isLogin: Bool {
        if let _info = loginInfo {
            return !_info.token.isEmpty
        }
        return false
    }
    
    ///  通知更新用户token
    func finishLoginSuccess(_ token: String) {
        NotificationCenter.default.post(name: .erp.loginSuccess, object: token)
    }
    
    /// 用户基本信息缓存
    var userInfo: UserGrandModel? {
        didSet {
            if let userInfo {
                let apiPermissions = userInfo.permissions.filter({ $0.hasPrefix("api") })
                permission = UserPermissionsModel(permissionSet: Set(apiPermissions))
            } else {
                permission = UserPermissionsModel(permissionSet: [])
            }
        }
    }
    
    /// 权限处理
    var permission: UserPermissionsModel = UserPermissionsModel(permissionSet: [])
     
    /// 退出登录
    func logout() {
        userInfo = nil
        loginInfo = nil
        NotificationCenter.default.post(name: .erp.logoutSuccess, object: nil)
    }

}

private extension UserManager {
    
    func saveCacheLoginInfo(_ user: LoginModel?) {
        guard let userJson = user?.toDictionary(),
              let data = try? JSONSerialization.data(withJSONObject: userJson, options: .prettyPrinted) else {
            return
        }
        Defaults[\.loginInfoJson] = data
    }
    
    func readCacheLoginInfo() -> LoginModel? {
        guard let userData = Defaults[\.loginInfoJson],
              let userJson = try? JSONSerialization.jsonObject(with: userData) as? [String: Any],
              let model = LoginModel.deserialize(from: userJson) else {
            return nil
        }
        return model
    }
    
}


/// 权限相关
extension UserManager {
    
}
