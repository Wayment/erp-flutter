//
//  PrintReceiptModel.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import Foundation
import SmartCodable

/// 销售单模板信息
// MARK: - 销售单模板信息
struct PrintReceiptModel: SmartCodable {
    /// 底部logo
    var bottomUrl: String?
    /// 顶部logo
    var topUrl: String?
}
