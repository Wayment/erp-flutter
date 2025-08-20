//
//  MineFeatureEnum.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import Foundation

enum MineFeatureType {
    case role
    case staff
    case password
    case about
    
    var title: String {
        switch self {
        case .role:     return "角色管理"
        case .staff:    return "员工管理"
        case .password: return "修改密码"
        case .about:    return "关于我们"
        }
    }
    
    var iconName: String {
        switch self {
        case .role:     return "mine_feature_role"
        case .staff:    return "mine_feature_staff"
        case .password: return "mine_feature_password"
        case .about:    return "mine_feature_about"
        }
    }
}
