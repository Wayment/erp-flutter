//
//  DepartmentModel.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import SmartCodable

/// 所属部门信息
///
/// SysDept
// MARK: - SysDept
struct DepartmentModel: SmartCodable {
    var deptId: Int = 0
    /// 部门名称
    var deptName: String = ""
    
    /// 部门负责人
    var leader: String?
    /// 子部门，无限层级
    var children: [DepartmentModel] = []
    var parentId: Int?
    var parentName: String?
    var status: String?

    var delFlag: String?
    /// 地址
    var email: String?
    var orderNum: Int = 0
    var phone: String?
    var remark: String?
    var updateTime: Date?
    var ancestors: String?
}
