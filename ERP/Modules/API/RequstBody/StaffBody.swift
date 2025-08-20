//
//  StaffBody.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

/// 创建员工
struct StaffBody: SmartCodable {
    var avatar: String?
    var nickName: String?
    var phonenumber: String?
    var userName: String?
    
    var postIds: [Int]?
    var roleIds: [Int]?
    var deptId: Int?
    
    var userId: Int?
    var updateTime: String?
}
