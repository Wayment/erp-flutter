//
//  GoodsCategoryModel.swift
//  ERP
//
//  Created by wyman on 2025/3/19.
//

import Foundation
import SmartCodable

/// 商品分裂
struct GoodsCategoryModel: SmartCodable {
    /// 0是root，-1是常用
    var parentId: Int = 0
    var erpCategoryId: Int = 0
    var categoryName: String = ""
    var surface: String = "N"
    
    var children: [GoodsCategoryModel] = []
    
    /// 是否钟表
    var isSurface: Bool {
        return surface == "Y"
    }
}
