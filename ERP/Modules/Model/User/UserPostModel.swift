//
//  UserPostModel.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import SmartCodable

/// 用户身份
struct UserPostModel: SmartCodable {
    /// 身份ID
    var postId: Int = 0
    /// 身份名称
    var postName: String = ""
    /// 排序
    var postSort: Int = 0
    /// 状态
    var status: String = ""
}
