//
//  RoleBody.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable


/// 创建角色
struct RoleBody: SmartCodable {
    
    /// 角色ID
    var roleId: Int?
    /// 角色名称
    var roleName: String?
    /// 备注
    var remark: String?
    var status: String = "0"
    var updateTime: String?
    
    /// 销售数据 出库记录权限，字典 ：     bus_sales_data_scope
    var outboundRole: Int?
    /// 销售价权限，对应字典     bus_price_column_scope
    var salesPriceRole: Int?
    /// 成交价权限，对应字典     bus_price_column_scope
    var transactionPriceRole: Int?
    /// 成本价权限，对应字典     bus_price_column_scope
    var costPriceRole: Int?
    /// 专柜价权限，对应字典     bus_price_column_scope
    var counterPriceRole: Int?
    /// 同行价权限，对应字典     bus_price_column_scope
    var tradePriceRole: Int?
    /// 商品数据权限，字典bus_goods_data_scope
    var productRole: Int?
    /// 待上架商品，1:是  0：否
    var pendingListingRole: String?

    /// 商品来源客户数据权限，;1:是  0：否
    var productSourceCustomerRole: Int?
    /// 销售客户数据权限，;1:是  0：否
    var salesCustomerRole: Int?

    /// 菜单权限
    var menuIds: [Int]?
}
