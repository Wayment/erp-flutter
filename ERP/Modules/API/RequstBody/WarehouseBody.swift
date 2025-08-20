//
//  WarehouseBody.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

/// 仓库创建
struct WarehouseBody: SmartCodable {
    
    var erpWarehouseId: Int?
    var updateTime: String?
    
    /// 仓库名称，仓库名称
    var warehouseName: String?
    
    /// 仓库类型，1:总部仓。2：门店仓.对应字典bus_warehouse_type
    var type: String?
    
    /// 关联部门权限，字典为bus_warehouse_dept
    var warehousePermission: String?
    
    /// 可查看部门，数组
    var erpWarehouseDeptList: [WarehouseDeptBody]?

    /// 备注，备注
    var remark: String?
}

struct WarehouseDeptBody: SmartCodable {
    var deptId: Int = 0
}
