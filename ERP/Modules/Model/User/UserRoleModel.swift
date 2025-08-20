//
//  UserRoleModel.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import SmartCodable

/// 用户角色
struct UserRoleModel: SmartCodable {
    
    /// 角色ID
    var roleId: Int = 0
    /// 角色编码
    var roleKey: String = ""
    /// 角色名称
    var roleName: String = ""
    var roleSort: Int = 0
    /// 备注
    var remark: String = ""
    /// 状态，0=正常,1=停用
    var status: String = "0"
    

    /// 销售数据 出库记录权限，字典 ：     bus_sales_data_scope
    var outboundRole: Int = -1
    /// 销售价权限，对应字典     bus_price_column_scope
    var salesPriceRole: Int = -1
    /// 成交价权限，对应字典     bus_price_column_scope
    var transactionPriceRole: Int = -1
    /// 成本价权限，对应字典     bus_price_column_scope
    var costPriceRole: Int = -1
    /// 专柜价权限，对应字典     bus_price_column_scope
    var counterPriceRole: Int = -1
    /// 同行价权限，对应字典     bus_price_column_scope
    var tradePriceRole: Int = -1
    /// 商品数据权限，字典bus_goods_data_scope
    var productRole: Int = -1
    
    /// 待上架商品，1:是  0：否
    var pendingListingRole: String = "-1"
    /// 商品来源客户数据权限，;1:是  0：否
    var productSourceCustomerRole: Int = -1
    /// 销售客户数据权限，;1:是  0：否
    var salesCustomerRole: Int = -1
    
    var updateTime: String = Date().erp.fullDateString()

}


/// 用户角色权限
struct RoleMenuModel: SmartCodable {
    
    var disabled: Bool = true
    /// 菜单ID
    var id: Int = 0
    /// 菜单名称
    var label: String = ""
    /// 子菜单
    var children: [RoleMenuModel] = []

}


/// 用户角色
struct UserRoleGrandModel: SmartCodable {
    
    var data: UserRoleModel = UserRoleModel()
    /// 所有菜单权限
    var menus: [RoleMenuModel] = []
    /// 拥有的菜单权限id
    var checkedKeys: [Int] = []
}
