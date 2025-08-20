//
//  UserDefaultsKey.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import SwiftyUserDefaults

extension DefaultsKeys {
    
    /// 登录信息
    var loginInfoJson: DefaultsKey<Data?> { .init("loginInfoJson", defaultValue: nil) }
    
    /// 搜索盘点历史记录
    var stocktakingSearchHistoryList: DefaultsKey<[String]> { .init("stocktakingSearchHistoryList", defaultValue: []) }

    var printerJson: DefaultsKey<String?> { .init("printerJson", defaultValue: nil) }

    var importDraftJson: DefaultsKey<String?> { .init("importDraftJson", defaultValue: nil) }
    
    /// 出库类型
    var lastExportSalesType: DefaultsKey<String?> { .init("lastExportSalesType", defaultValue: nil) }
    /// 收款方式
    var lastExportPayType: DefaultsKey<String?> { .init("lastExportPayType", defaultValue: nil) }
    /// 销售渠道
    var lastExportChannelType: DefaultsKey<String?> { .init("lastExportChannelType", defaultValue: nil) }
    /// 配送方式
    var lastExportDeliveryType: DefaultsKey<String?> { .init("lastExportDeliveryType", defaultValue: nil) }
}
