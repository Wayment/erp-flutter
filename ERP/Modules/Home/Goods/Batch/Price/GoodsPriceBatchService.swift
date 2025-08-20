//
//  GoodsPriceBatchService.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit

class GoodsPriceBatchService {
    
    var cacheEditData: [Int: GoodsBatchItemBody] = [:]
    
    func updatePrice(_ id: Int, type: GoodsPriceType, value: String) {
        var cacheBody = getItemBody(id)
        if cacheBody == nil {
            cacheBody = GoodsBatchItemBody()
        }
        switch type {
        case .salesPrice:
            cacheBody?.salesPrice = value
        case .costPrice:
            cacheBody?.costPrice = value
        case .tradePrice:
            cacheBody?.tradePrice = value
        case .counterPrice:
            cacheBody?.counterPrice = value
        }
        cacheEditData[id] = cacheBody
    }
    
    func getItemBody(_ id: Int) -> GoodsBatchItemBody? {
        return cacheEditData[id]
    }
    
    func getEditItemList() -> [GoodsBatchItemBody] {
        var list: [GoodsBatchItemBody] = []
        cacheEditData.values.forEach { itemBody in
            list.append(itemBody)
        }
        return list
    }

}
