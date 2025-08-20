//
//  DepartmentUserModel.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import SmartCodable

// MARK: - SysDept
struct DepartmentUserModel: SmartCodable {
    var deptId: Int = 0
    /// 部门名称
    var deptName: String = ""
    /// 用户列表
    var userList: [UserInfoModel] = []
}
