//
//  OrderModel.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import Foundation
import SmartCodable


enum OrderSalesType: String, SmartCaseDefaultable {
    case sale  = "1" // 销售出库
    case other = "2" // 其他出库
}

enum OrderGoodsStatus: String, SmartCaseDefaultable {
    case complte = "1" // 已完成
    case cancle = "2"  // 已取消
}

enum OrderStatus: String, SmartCaseDefaultable {
    case complte = "0" // 开单
    case cancle = "1"  // 订单已取消
}

// MARK: - DataClass
struct OrderGrandModel: SmartCodable {
    var orderStatis: OrderStatisModel?
    var rows: [OrderModel] = []
    var total: Int = 0
}

/// 订单统计对象
// MARK: - 订单统计对象
struct OrderStatisModel: SmartCodable {
    /// 渠道统计信息
    var channelList: [OrderStatisModel] = []
    /// 成本
    var costPrice: Double = 0
    /// 显示条目
    var displayLabel: String?
    /// 利润
    var grossMargin: Double = 0
    /// 利润率
    var marginProfit: String = ""
    /// 出库单金额
    var orderAmout: Double = 0
    /// 订单数
    var orderNum: Int = 0
    /// 商品数
    var productNum: Int = 0
    /// 销售类型统计信息
    var saleTypeList: [OrderStatisModel] = []
}


/// 订单（出库单）实体
// MARK: - 订单出库单实体
struct OrderModel: SmartCodable {
    /// 创建者
    var createBy: String = ""
    /// 创建时间
    var createTime: String = ""
    /// 收货人手机号
    var deliveryMobile: String = ""
    /// 配送方式;字典delivery_mothd
    var deliveryMothd: String = ""
    /// 收货人
    var deliveryName: String = ""
    /// 销售员部门ID
    var deptId: Int?
    var deptName: String = ""
    /// 订单ID
    var erpOrderId: Int = 0
    /// 订单明细
    var erpOrderLineList: [OrderGoodsModel] = []
    /// 物流
    var logisticsName: String?
    /// 物流单号
    var logisticsNo: String?
    /// 订单金额
    var orderAmount: Double = 0
    /// 订单号
    var orderNumber: String = ""
    /// 付款方式;字典pay_type
    var payType: String = ""
    /// 商品信息，json
    var productMsg: String?
    /// 商品数量
    var productNum: Int = 0
    var remark: String?
    /// 退货金额
    var returnAmount: Double?
    /// 退货状态;对应字典 business_return_status0：没退货。1：部分退货，2：全部退货
    var returnStatus: String?
    /// 销售渠道;字典 business_reservation_channel
    var salesChannel: String = ""
    /// 销售员ID
    var salesId: Int = 0
    var salesName: String = ""
    /// 销售时间 格式yyyy-MM-dd
    var salesTime: String?
    /// 出库类型;字典 business_sales_type
    var salesType: OrderSalesType = .sale
    /// 销售客户手机号
    var sallesCustomerMobile: String?
    /// 销售客户名称
    var sallesCustomerName: String = ""
    /// 状态;对应字典 business_order_status
    var status: OrderStatus = .complte
    /// 更新时间
    var updateTime: String?
}

/// 订单明细实体
// MARK: - 订单明细实体
struct OrderGoodsModel: SmartCodable {
    /// 拼接命名
    var allName: String = ""
    /// 创建者
    var createBy: String = ""
    /// 创建时间
    var createTime: String = ""
    /// 品牌名称
    var erpBrandName: String?
    /// 品类名称
    var erpCategoryName: String?
    /// 订单ID
    var erpOrderId: Int = 0
    /// 订单明细ID
    var erpOrderLineId: Int = 0
    /// 商品ID
    var erpProductId: Int = 0
    /// 预定单ID
    var erpReservationId: Int?
    var grossMargin: Double = 0
    /// 直播场次
    var liveName: String = ""
    /// 单价
    var productAmount: Double = 0
    /// 成本价
    var costPirce: String = ""
    /// 商品主图
    var productImage: String = ""
    /// 商品名称
    var productName: String = ""
    /// 数量
    var productNum: Int = 0
    var remark: String?
    /// 预定状态，预定状态;0:否，1：是
    var reservationStatus: String = "0"
    /// 状态，对应字典 business_order_line_status
    var status: OrderGoodsStatus = .complte
    /// 店铺货编
    var storeProductCode: String = ""
    var updateTime: String?
}

extension OrderGoodsModel {
    var isReservation: Bool {
        return reservationStatus == "1"
    }
}
