//
//  DeptTreeModel.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import Foundation
import SmartCodable

struct DeptTreeModel: SmartCodable {
    var id: Int = 0
    var label: String = ""
    var disabled: Bool = true
    /// 子部门，无限层级
    var children: [DeptTreeModel] = []
    /// 负责人
    var leader: String?

    
    /// 上级部门名称
    var parentLabel: String?
}
