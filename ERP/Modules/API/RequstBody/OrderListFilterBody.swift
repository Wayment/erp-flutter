//
//  OrderListFilterBody.swift
//  ERP
//
//  Created by wyman on 2025/4/10.
//

import Foundation
import MarkhorKit
import SmartCodable

struct OrderListFilterBody: SmartCodable {
    
    var page: OrderListFilterPageBody = OrderListFilterPageBody()

    // 商品名称/店编/货编等关键字
    var keyWord: String?
    
    /// 出库类型;字典 business_sales_type,多个以逗号分隔
    var salesType: String?
    
    /// 销售时间开始 格式yyyy-MM-dd
    var salesTimeBegin: Date?
    /// 销售时间结束 格式yyyy-MM-dd
    var salesTimeEnd: Date?
    
    /// 入库时间开始 格式yyyy-MM-dd
    var storageTimeBegin: Date?
    /// 入库时间结束 格式yyyy-MM-dd
    var storageTimeEnd: Date?
    
    /// 到货时间开始 格式yyyy-MM-dd
    var arrivalTimeBegin: Date?
    /// 到货时间结束 格式yyyy-MM-dd
    var arrivalTimeEnd: Date?
    
    /// 上架时间开始 格式yyyy-MM-dd
    var putOnTimeTimeBegin: Date?
    /// 上架时间结束 格式yyyy-MM-dd
    var putOnTimeTimeEnd: Date?
    
    
    /// 品牌id,多个以逗号分隔
    var erpBrandIds: String?
    /// 品类id,多个以逗号分隔
    var erpCategoryIds: String?
    /// 商品来源。字典为business_product_source ,多个以逗号分隔
    var productSource: String?
    /// 销售渠道;字典 business_reservation_channel,多个以逗号分隔
    var salesChannel: String?
    
    /// 销售员ID,多个以逗号分隔
    var salesList: [UserInfoModel] = []
    /// 推广员ID列表,多个以逗号分隔
    var promoterList: [UserInfoModel] = []
    /// 入库员ID,多个以逗号分隔
    var importList: [UserInfoModel] = []
    /// 客服ID,多个以逗号分隔
    var customerList: [UserInfoModel] = []
    
    
    /// 来源客户名称
    var customerName: String?
    /// 来源客户手机号
    var customerMobile: String?

    
    /// 商品类型。字典为business_product_type ,多个以逗号分隔
    var productType: String?
    /// 成色。字典为business_product_fineness,多个以逗号分隔
    var fineness: String?
    


    /// 订单ID
    var erpOrderId: Int?
    /// 附件情况字典：business_attachment,多个以逗号分隔
    var erpProductAttachmentCode: String?
    /// 订单号
    var orderNumber: String?
    /// 退货状态;对应字典 business_return_status ,多个以逗号分隔
    var returnStatus: String?
    /// 回收员ID列表,多个以逗号分隔
    var recyclerIds: String?
    /// 销售客户
    var sallesCustomerName: String?
    /// 状态;对应字典 business_order_status,多个以逗号分隔
    var status: String?


    
    
    func toFilterParams() -> [String: Any] {
        var params = [String: Any]()
        params["page"] = page.toDictionary()
        if let keyWord, !keyWord.isEmpty {
            params["keyWord"] = keyWord
        }
        
        params["salesType"] = salesType
        
        let dateFormat: String = "yyyy-MM-dd"
        params["salesTimeBegin"] = salesTimeBegin?.customDateFormat(dateFormat)
        params["salesTimeEnd"] = salesTimeEnd?.customDateFormat(dateFormat)
        params["storageTimeBegin"] = storageTimeBegin?.customDateFormat(dateFormat)
        params["storageTimeEnd"] = storageTimeEnd?.customDateFormat(dateFormat)
        params["arrivalTimeBegin"] = arrivalTimeBegin?.customDateFormat(dateFormat)
        params["arrivalTimeEnd"] = arrivalTimeEnd?.customDateFormat(dateFormat)
        params["putOnTimeTimeBegin"] = putOnTimeTimeBegin?.customDateFormat(dateFormat)
        params["putOnTimeTimeEnd"] = putOnTimeTimeEnd?.customDateFormat(dateFormat)
        
        params["erpBrandIds"] = erpBrandIds
        params["erpCategoryIds"] = erpCategoryIds
        params["productSource"] = productSource
        params["salesChannel"] = salesChannel
        params["salesType"] = salesType

        if salesList.count > 0 {
            params["salesId"] = salesList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        if promoterList.count > 0 {
            params["salesId"] = promoterList.map({ "\($0.userId)" }).joined(separator: ",")
        }
        if importList.count > 0 {
            params["userId"] = importList.map({ "\($0.userId)" }).joined(separator: ",")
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


struct OrderListFilterPageBody: SmartCodable {
    /// 排序的方向desc或者asc
    var isAsc: String?
    /// 排序列
    var orderByColumn: String?
    /// 页数
    var pageNum: Int = 1
    /// 每页显示记录数
    var pageSize: Int = APIConfig.pageSize
    var reasonable: Bool?
}
