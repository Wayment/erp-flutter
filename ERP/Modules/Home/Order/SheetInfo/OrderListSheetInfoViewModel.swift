//
//  OrderListSheetInfoViewModel.swift
//  ERP
//
//  Created by wyman on 2025/4/14.
//

import Foundation
import MarkhorKit


enum OrderListSheetInfoViewType {
    case single
    case multi
    case three
    case four
}

struct OrderListSheetInfoViewModel {
    var viewType: OrderListSheetInfoViewType
    var name: String?
    var value: String?
    var childs: [OrderListSheetInfoViewModel]?
    var sectionTitle: String?
}
