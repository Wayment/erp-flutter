//
//  ReservationBody.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

/// 创建预订单
struct ReservationBody: SmartCodable {
    
    /// 预定单ID
    var erpReservationId: Int?
    var updateTime: String?

    /// 商品id
    var erpProductId: Int?
    
    /// 销售客户名称
    var sallesCustomerName: String?
    /// 销售客户手机号
    var sallesCustomerMobile: String?
    
    /// 预定金额
    var salesPrice: Double?
    /// 预定数量
    var salesNum: Int?
    
    /// 预定单渠道;字典 business_reservation_channel。字典为business_reservation_channel
    var reservationChannel: String?
    
    /// 销售员ID
    var salesId: Int?

    /// 配送方式;字典delivery_mothd。字典为delivery_mothd
    var deliveryMothd: String?
    
    var remark: String?
    
}
