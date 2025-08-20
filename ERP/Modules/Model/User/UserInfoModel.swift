//
//  UserInfoModel.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import SmartCodable


// MARK: - DataClass
struct UserGrandModel: SmartCodable {
    /// 权限数组
    var permissions: [String] = []
    /// 角色数组
    var roles: [String] = []
    /// 用户信息
    var user: UserInfoModel = UserInfoModel()
}

/// 用户信息
///
/// SysUser
// MARK: - SysUser
struct UserInfoModel: SmartCodable {
    /// 用户ID，用户ID,修改时必传
    var userId: Int = 0
    /// 用户登录名称
    var userName: String = ""
    /// 头像地址
    var avatar: String = ""
    /// 用户昵称
    var nickName: String = ""
    var password: String = ""
    /// 手机号
    var phonenumber: String = ""
    /// 帐号状态(0正常 1停用)
    var status: String = ""

    /// 所属部门信息
    var dept: DepartmentModel?
    /// 部门ID
    var deptId: Int = 0
    /// 部门名称
    var deptName: String = ""
    /// 身份ID数组
    var postIds: [Int] = []
    /// 身份，已拼接
    var postNames: String = ""
    /// 角色ID
    var roleId: Int = 0
    /// 角色数据
    var roleIds: [Int] = []
    /// 拥有的角色名称，已拼接
    var roleNames: String = ""
    var roles: [UserRoleModel] = []

    
    /// 是否有后台登录权限 ，0=否,1=是
    var loginPermission: String = "0"
    /// 性别，参考性别字典
    var sex: String = ""
    /// 备注
    var remark: String = ""
    /// 邮箱
    var email: String = ""
    /// 登录IP
    var loginIp: String = ""
    var delFlag: String = ""
    /// 上次登录日期
    var loginDate: Date?
    /// 更新时间
    var updateTime: String?
}


extension UserInfoModel {
    var isBlock: Bool {
        return status == "1"
    }
}
