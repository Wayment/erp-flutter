//
//  GoodsListFullFilterNode.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import Foundation

enum GoodsListFullFilterType: CaseIterable {
    case putWarehouseTime
    case arrivalTime
    case putawayTime
    
    case brand
    case category
    case source
    case goodsStatus
    case lockStatus
    case businessStatus
    
    case promoter
    case recycler
    case customer
    
    case consumerName
    case consumerPhone
    
    case goodsType
    case goodsLevel
    
    /// 订单的
    case saleTime
    case salesChannel
    case salesType
    case saler
    case importer
    
    var name: String {
        switch self {
        case .putWarehouseTime: return "入库时间范围"
        case .arrivalTime:      return "到货时间范围"
        case .putawayTime:      return "上架时间范围"
        case .brand:            return "品牌"
        case .category:         return "一级品类"
        case .source:           return "商品来源"
        case .goodsStatus:      return "商品状态"
        case .lockStatus:       return "库存锁定状态"
        case .businessStatus:   return "业务状态"
        case .promoter:         return "推广员"
        case .recycler:         return "回收员"
        case .customer:         return "客服"
        case .consumerName:     return "来源客户名称"
        case .consumerPhone:    return "来源客户手机号"
        case .goodsType:        return "商品类型"
        case .goodsLevel:       return "商品成色"
            
        case .saleTime:         return "销售时间"
        case .salesChannel:     return "销售渠道"
        case .salesType:        return "出库原因"
        case .saler:            return "销售员"
        case .importer:         return "入库员"
        }
    }

}



