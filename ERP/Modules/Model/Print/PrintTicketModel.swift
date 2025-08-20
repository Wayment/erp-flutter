//
//  PrintTicketModel.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import Foundation
import SmartCodable

/// 配置项类型;，1:动态文本项。2：动态价格项。3：动态二维码项，4：静态文本
enum PrintTicketConfirmItemType: String, SmartCaseDefaultable {
    case dynamicText = "1"
    case dynamicPrice = "2"
    case dynamicCode = "3"
    case staticText = "4"
}

// MARK: - Row
struct PrintTicketModel: SmartCodable {
    /// 模板配置
    var configList: [PrintTicketConfirmItemModel] = []
    var createBy: String = ""
    var createById: Int = 0
    var createTime: String = ""
    /// 是否显示标题;0:否。1：是。显示内容参数sys.print.title
    var displayTitle: String = ""
    /// 适用品类id;适用品类，逗号分隔
    var erpCategoryId: String = ""
    var erpCategoryNames: String = ""
    var erpPrintName: String = ""
    var erpPrintTagId: Int = 0
    var pringTageBo: Int?
    var printConfig: String?
    var remark: String?
    var title: String?
    var updateBy: String?
    var updateTime: String?
}

// MARK: - ConfigList
struct PrintTicketConfirmItemModel: SmartCodable {
    /// 配置项ID
    var contentId: Int = 0
    /// 配置项名称
    var contentName: String = ""
    /// 配置项类型;，1:动态文本项。2：动态价格项。3：动态二维码项，4：静态文本
    var contentType: PrintTicketConfirmItemType = .dynamicText
    /// 默认内容
    var defaultContent: String = ""
    /// 是否显示label;，1:显示。2：隐藏。 当2时，打印中不显示labe
    var isDisplay: String?
    /// 映射字段;，用此字段可以对应商品返回的信息对应字段
    var mapField: String?
    /// 互斥提示语，;当选中两个互斥项时弹出的建议语
    var mutualContent: String?
    /// 互斥配置项id，;当前配置项与互斥项同时选中时，要弹出建议提示
    var mutualId: Int?
    var remark: String?
    
    var sort: Int = 0
    
    var isCurrentDispay: Bool {
        return isDisplay == "1"
    }
}

// MARK: - ConfigList
struct PrintTicketConfigModel: SmartCodable {
    var contentList: [PrintTicketConfirmItemModel] = []
    var categoryList: [GoodsCategoryModel] = []
}


extension PrintTicketModel {
    var isHiddenTitle: Bool {
        return displayTitle == "0"
    }
}
