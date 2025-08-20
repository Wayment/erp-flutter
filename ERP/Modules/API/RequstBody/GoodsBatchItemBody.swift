//
//  GoodsBatchItemBody.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//


import Foundation
import SmartCodable

/// 商品批量子对象
// MARK: - 商品批量子对象
struct GoodsBatchItemBody: SmartCodable {
    /// 商品ID
    var erpProductId: Int?
    /// 成本价
    var costPrice: String?
    /// 专柜价
    var counterPrice: String?
    /// 销售价
    var salesPrice: String?
    /// 同行价
    var tradePrice: String?
}


struct GoodsBatchBody: SmartCodable {
    var productList: [GoodsBatchItemBody]?
}
