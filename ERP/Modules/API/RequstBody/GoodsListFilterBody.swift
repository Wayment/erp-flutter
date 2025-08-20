//
//  GoodsListFilterBody.swift
//  ERP
//
//  Created by wyman on 2025/3/29.
//

import Foundation
import SmartCodable

struct GoodsListFilterBody: SmartCodable {
    
    /// 关键词
    var keyWord: String?
    
    /// 顺序/倒序，倒序desc/descending   ;正序 asc/ascending
    var isAsc: String?
    /// 排序列，价格排序：costPrice。入库时间排序：storageTime
    var orderByColumn: String?
    
    /// 仓库ID
    var erpWarehouseIds: String?
    /// 商品状态。字典为business_product_status
    var status: String?
    /// 商品来源。字典为business_product_source
    var productSource: String?
    /// 品牌ID
    var erpBrandIds: String?
    /// 品类id
    var erpCategoryIds: String?
    
    /// 入库时间开始 yyyy-MM-dd
    var paramsBeginStorageTime: Date?
    /// 入库时间结束yyyy-MM-dd
    var paramsEndStorageTime: Date?
    /// 到货时间开始
    var paramsBeginArrivalTime: Date?
    /// 到货时间结束
    var paramsEndArrivalTime: Date?
    /// 上架开始时间
    var paramsBeginPutOnTime: Date?
    /// 上架结束时间
    var paramsEndPutOnTime: Date?
    
    /// 入库员
    var importerList: [UserInfoModel] = []
    /// 推广员
    var promoterList: [UserInfoModel] = []
    /// 回收员ID
    var recyclerList: [UserInfoModel] = []
    /// 客服ID列表
    var customerList: [UserInfoModel] = []

    /// 来源客户名称
    var customerName: String?
    /// 来源客户手机号
    var customerMobile: String?

    /// 商品类型。字典为business_product_type
    var productType: String?
    /// 商品成色，对应字典 business_product_fineness
    var fineness: String?

    /// 过滤上架的商品列表（出库，预定，移库等）
    var localIsOnlyOn: Bool = false
    /// 指定一页数量
    var localLimitPageSize: Int?
    
    func toFilterParams() -> [String: Any] {
        var params = [String: Any]()
        if let keyWord, !keyWord.isEmpty {
            params["keyWord"] = keyWord
        }
        params["isAsc"] = isAsc
        params["orderByColumn"] = orderByColumn
        
        params["erpWarehouseIds"] = erpWarehouseIds
        params["status"] = status
        params["productSource"] = productSource
        params["erpBrandIds"] = erpBrandIds
        params["erpCategoryIds"] = erpCategoryIds
        
        let dateFormat: String = "yyyy-MM-dd"
        params["params[beginStorageTime]"] = paramsBeginStorageTime?.customDateFormat(dateFormat)
        params["params[endStorageTime]"] = paramsEndStorageTime?.customDateFormat(dateFormat)
        params["params[beginArrivalTime]"] = paramsBeginArrivalTime?.customDateFormat(dateFormat)
        params["params[endArrivalTime]"] = paramsEndArrivalTime?.customDateFormat(dateFormat)
        params["params[beginPutOnTime]"] = paramsBeginPutOnTime?.customDateFormat(dateFormat)
        params["params[endPutOnTime]"] = paramsEndPutOnTime?.customDateFormat(dateFormat)
        
        if importerList.count > 0 {
            params["userId"] = importerList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        if promoterList.count > 0 {
            params["promoterIds"] = promoterList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        if recyclerList.count > 0 {
            params["recyclerIds"] = recyclerList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        if customerList.count > 0 {
            params["customerServiceIds"] = customerList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        
        params["customerName"] = customerName
        params["customerMobile"] = customerMobile
        
        params["productType"] = productType
        params["fineness"] = fineness

        return params
    }
    
}
