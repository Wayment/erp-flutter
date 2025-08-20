//
//  WarehouseModel.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

/// 仓库管理实体
// MARK: - 仓库管理实体
struct WarehouseModel: SmartCodable {
    
    /// 仓库id
    var erpWarehouseId: Int = 0
    /// 仓库名称
    var warehouseName: String = ""
    var color: String = ""
    /// 仓库类型，1:总部仓。2：门店仓.对应字典bus_warehouse_type
    var type: String = "-1"
    
    var createBy: String = ""
    var createById: Int = 0
    var createTime: String = ""
    var delFlag: String = ""
    var remark: String = ""

    /// 库存数
    var stockNum: Int = 0
    /// 本月入库数
    var inputNum: Int = 0
    /// 库存成本
    var costPrice: Double = 0
    var needCount: String = ""

    /// 有权限的部门
    var erpWarehouseDeptList: [ERPWarehouseDept] = []
    var deptId: Int?

    /// 排序
    var sort: Int?
    /// 状态。字典为bus_status
    var status: String?
    /// 关联部门。字典为bus_warehouse_dept
    var warehousePermission: String = "-1"
    /// 业务状态。字典为bus_warehouse_stauts
    var warehouseStauts: String?
    
    var updateTime: String?
}

/// ErpWarehouseDept
// MARK: - ERPWarehouseDept
struct ERPWarehouseDept: SmartCodable {
    var createById: Int = 0
    /// deptId
    var deptId: Int = 0
    var erpWarehouseId: Int = 0
    var remark: String?
    var updateTime: Date?
}
