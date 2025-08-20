//
//  ReservationModel.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

enum ReservationStatus: String, SmartCaseDefaultable {
    /// 待开单
    case wait       = "0"
    /// 已开单
    case done       = "1"
}

struct ReservationGrandModel: SmartCodable {
    var rows: [ReservationModel] = []
    var statistics: ReservationStatisticsModel = ReservationStatisticsModel()
}

struct ReservationModel: SmartCodable {
    var createById: Int = 0
    /// 配送方式;字典delivery_mothd。字典为delivery_mothd
    var deliveryMothd: String?
    var deptId: Int = 0
    /// 商品id
    var erpProductId: Int = 0
    /// 预定单ID
    var erpReservationId: Int = 0
    /// 订单号
    var orderNumber: String = ""
    /// 商品图片URL
    var productImage: String = ""
    /// 商品名称
    var productName: String = ""
    var remark: String?
    /// 预定单渠道;字典 business_reservation_channel。字典为business_reservation_channel
    var reservationChannel: String?
    /// 销售员ID
    var salesId: Int?
    var salesName: String?
    /// 预定数量
    var salesNum: Int = 0
    /// 预定金额
    var salesPrice: Double = 0
    /// 销售客户手机号
    var sallesCustomerMobile: String?
    /// 销售客户名称
    var sallesCustomerName: String?
    /// 状态;对应字典 business_reservation_status。字典为business_reservation_status
    var status: ReservationStatus = .wait
    /// 成本价
    var costPrice: Double = 0
    /// 店编
    var storeProductCode: String = ""
    var updateTime: String?
    var createTime: String = ""
}

struct ReservationStatisticsModel: SmartCodable {
    /// 库存成本明细
    var costList: [ReservationStatisticsDictModel] = []
    /// 库存成本/定金金额
    var costTotal: Double = 0
    /// 历史库存件数
    var hisStoreNum: Int = 0
    /// 在库锁定件数
    var lockStoreNum: Int = 0
    /// 退货件数
    var returnStoreNum: Int = 0
    /// 销售件数/定货件数
    var salesStoreNum: Int = 0
    /// 库存明细
    var storeList: [ReservationStatisticsDictModel] = []
    /// 库存件数
    var storeNum: Int = 0
}

/// 统计明细对象
// MARK: - 统计明细对象
struct ReservationStatisticsDictModel: SmartCodable {
    /// 显示内容
    var label: String?
    /// 值
    var value: String?
}
