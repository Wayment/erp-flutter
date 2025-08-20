//
//  PrintTickerBody.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import Foundation
import SmartCodable

// MARK: - Request
struct PrintTickerBody: SmartCodable {
    /// 模板配置
    var configList: [PrintTickerConfigItemBody] = []
    /// 是否显示标题;0:否。1：是。显示内容参数sys.print.title
    var displayTitle: String?
    /// 适用品类id;适用品类，逗号分隔
    var erpCategoryId: String?
    
    var erpPrintTagId: Int?
    var updateTime: String?
}

// MARK: - ConfigList
struct PrintTickerConfigItemBody: SmartCodable {
    /// 配置项ID
    var contentId: Int?
    /// 配置项名称
    var contentName: String?
    /// 配置项类型;，1:动态文本项。2：动态价格项。3：动态二维码项，4：静态文本
    var contentType: PrintTicketConfirmItemType?
    /// 默认内容
    var defaultContent: String?
    /// 是否显示label;，1:显示。2：隐藏。 当2时，打印中不显示labe
    var isDisplay: String?
    
    var mapField: String?
    var mutualContent: String?
    var mutualId: Int?
    var remark: String?

    var sort: Int = 0
}

extension PrintTicketConfirmItemModel {
    func toItemBody() -> PrintTickerConfigItemBody {
        var body = PrintTickerConfigItemBody()
        body.contentId = contentId
        body.contentName = contentName
        body.contentType = contentType
        body.defaultContent = defaultContent
        body.isDisplay = isDisplay
        body.mapField = mapField
        body.mutualContent = mutualContent
        body.mutualId = mutualId
        body.remark = remark
        body.sort = sort
        return body
    }
}
