//
//  GoodsBrandModel.swift
//  ERP
//
//  Created by wyman on 2025/3/19.
//

import Foundation
import SmartCodable

/// 商品品牌
struct GoodsBrandModel: SmartCodable {
    var erpBrandId: Int = 0
    var brandName: String = ""
    var brandEnglishName: String = ""
}
