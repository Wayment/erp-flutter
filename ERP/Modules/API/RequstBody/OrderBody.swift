//
//  OrderBody.swift
//  ERP
//
//  Created by wyman on 2025/4/7.
//

import Foundation
import SmartCodable

// MARK: - Request
struct OrderBody: SmartCodable {
    
    var erpOrderId: Int?
    var updateTime: String?
    
    /// 出库类型;字典 business_sales_type
    var salesType: String?
    
    /// 销售客户手机号
    var sallesCustomerMobile: String?
    /// 销售客户名称
    var sallesCustomerName: String?

    /// 付款方式;字典pay_type
    var payType: String?
    /// 销售渠道;字典 business_reservation_channel
    var salesChannel: String?
    
    /// 销售员ID
    var salesId: Int?
    /// 配送方式;字典delivery_mothd
    var deliveryMothd: String?
    
    /// 销售时间 格式yyyy-MM-dd
    var salesTime: String?
    
    /// 订单明细
    var erpOrderLineList: [OrderGoodsBody]?
    
    /// 备注
    var remark: String?

}

// MARK: - ERPOrderLineList
struct OrderGoodsBody: SmartCodable {
    /// 商品ID
    var erpProductId: Int?
    /// 预定单ID
    var erpReservationId: Int?
    /// 商品单价
    var productAmount: Double?
    /// 商品数量
    var productNum: Int?
}
