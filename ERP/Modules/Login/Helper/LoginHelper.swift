//
//  LoginHelper.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation

class LoginHelper {
    static func handleLoginSuccess(model: LoginModel) {
        UserManager.shared.loginInfo = model
        NotificationCenter.default.post(name: .erp.reloadKeyScene, object: nil)
    }
}
