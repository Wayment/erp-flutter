//
//  CommonDictModel.swift
//  ERP
//
//  Created by wyman on 2025/3/20.
//

import Foundation
import SmartCodable

struct CommonDictValue {
    /// 仓库关联部门类型-部分部门可见
    static let WarehousePermissionPart = "2"
}

/// 根据字典类型查询字典数据信息
struct CommonDicGrandtModel: SmartCodable {
    
    var dictType: CommonDataDictType = .unknown
    var dictName: String = ""
    var dataList: [CommonDictModel] = []
}

/// 根据字典类型查询字典数据信息
struct CommonDictModel: SmartCodable {
    /// 显示名称
    var dictLabel: String = ""
    /// 对应值
    var dictValue: String = ""
    /// 是否默认选 中。Y 是。N 否
    var isDefault: String = ""
}

extension CommonDictModel {
    static func boolList() -> [CommonDictModel] {
        var list: [CommonDictModel] = []
        list.append(CommonDictModel(dictLabel: "是", dictValue: "1"))
        list.append(CommonDictModel(dictLabel: "否", dictValue: "0"))
        return list
    }
}
