//
//  GoodsPrintItemModel.swift
//  ERP
//
//  Created by wyman on 2025/5/9.
//

import Foundation
import SmartCodable

enum GoodsPrintItemType: String, SmartCaseDefaultable {
    case title  = "1"
    case text   = "2"
    case qrcode = "3"
}

struct GoodsPrintItemModel: SmartCodable {
    /// 打印内容，type= 3 的时候会传erpProductId
    var printContent: String = ""
    /// 店铺编号。，type =3 的时候才有。
    var shopCode: String = ""
    /// 内容类型，，1：标题（居中）。2：普通文本（居左）。3：根据内容printContent生成二维码。
    var type: GoodsPrintItemType = .text
}
