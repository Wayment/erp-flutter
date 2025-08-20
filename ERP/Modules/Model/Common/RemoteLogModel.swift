//
//  RemoteLogModel.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import Foundation
import SmartCodable

/// 操作类型，1业务操作记录。2商品编辑
enum RemoteLogOperType: String, SmartCaseDefaultable {
    case business    = "1"
    case goods       = "2"
    
    var name: String {
        switch self {
        case .business: return "业务操作记录"
        case .goods:    return "商品编辑"
        }
    }
}

/// 跳转目标;1:订单详情页。2：预定单详情页
enum RemoteLogJumpType: String, SmartCaseDefaultable {
    case order  = "1"
    case book   = "2"
}

/// 商品日志实体
// MARK: - 商品日志实体
struct RemoteLogModel: SmartCodable {
    /// 日志主键
    var erpProductLogId: Int = 0
    /// 创建者
    var createBy: String = ""
    /// 创建时间
    var createTime: String = ""
    
    /// 操作类型，1业务操作记录。2商品编辑
    var operType: RemoteLogOperType = .business
    
    /// 人员ID
    var operId: Int = 0
    /// 操作人员
    var operName: String = ""
    /// 操作内容
    var operMsg: String = ""
    
    /// 操作时间 格式yyyy-MM-dd
    var operTime: String = ""

    /// 操作行为。
    var businessName: String = ""
    
    
    /// 渠道，字典为sys_login_source
    var channel: String?
    /// 业务ID
    var productId: Int?
    
    var orderNumber: String?
    
    var remark: String?
    
    var productName: String?
    var storeProductCode: String?
    
    /// 跳转目标;1:订单详情页。2：预定单详情页
    var jumpType: RemoteLogJumpType?
    var orderId: Int?
}
