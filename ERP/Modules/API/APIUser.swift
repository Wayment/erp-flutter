//
//  APIUser.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 用户
class APIUser {
    
    /// 用户信息
    static func userInfo() -> Single<UserGrandModel> {
        let params = [String: Any]()
        let path = "/api/common/getInfo"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request).map { userInfo in
            UserManager.shared.userInfo = userInfo as UserGrandModel
            return userInfo
        }
    }
    
    
    
}
