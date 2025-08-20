//
//  CommonDataManager.swift
//  ERP
//
//  Created by wyman on 2025/3/24.
//

import Foundation
import MarkhorKit
import SmartCodable
import SwiftDate

enum CommonDataDictType: String, SmartCaseDefaultable {
    case unknown
    
    /// 出库记录权限
    case bus_sales_data_scope
    // 同行价权限
    case bus_price_column_scope
    /// 商品数据权限
    case bus_goods_data_scope
    
    /// 仓库关联部门权限
    case bus_warehouse_dept
    /// 仓库类型
    case bus_warehouse_type
    
    /// 商品来源
    case business_product_source
    /// 商品类型
    case business_product_type
    /// 商品成色
    case business_product_fineness
    /// 商品附件
    case bus_attachment
    /// 状态
    case business_product_status
    
    /// 销售渠道
    case business_reservation_channel
    /// 配送方式
    case delivery_mothd
    /// 付款方式
    case pay_type
    /// 出库类型
    case business_sales_type
    
    /// 订单状态
    case business_order_status
    /// 订单商品状态
    case business_order_line_status
}

/// 后台的配置数据
class CommonDataManager: NSObject {
    
    static let shared = CommonDataManager()
   
    private var updateAllDictDate: Date?
    /// 全局字典刷新评率
    private let updateALLFrequency: TimeInterval = 5*60
    
    private var cacheDictData: [CommonDataDictType: [CommonDictModel]] = [:]
    private var cacheDictTypeValueData: [CommonDataDictType: [String: CommonDictModel]] = [:]

    /// 更新字典数据列表
    func setDictList(type: CommonDataDictType, list: [CommonDictModel]) {
        cacheDictData[type] = list
        setDictTypeValue(type: type, list: list)
    }
    
    /// 获取字典数据列表
    func getDictList(type: CommonDataDictType) -> [CommonDictModel] {
        return cacheDictData[type] ?? []
    }
    
    /// 更新字典数据kev-value
    func setDictTypeValue(type: CommonDataDictType, list: [CommonDictModel]) {
        var keyDict: [String: CommonDictModel] = [:]
        for item in list {
            keyDict[item.dictValue] = item
        }
        cacheDictTypeValueData[type] = keyDict
    }
    
    /// 获取字典数据key-value
    func getDictTypeValue(type: CommonDataDictType) -> [String: CommonDictModel] {
        return cacheDictTypeValueData[type] ?? [:]
    }
    
    func reloadDictData() {
        if let lastDate = updateAllDictDate {
            if Date().timeIntervalSince1970 - lastDate.timeIntervalSince1970 < updateALLFrequency {
                return
            }
        }
        APICommonData.allDictData().subscribe { list in
            self.updateAllDictDate = Date()
            self.buildData(list)
        }.disposed(by: rx.disposeBag)
    }
    
    private func buildData(_ list: [CommonDicGrandtModel]) {
        let cacheList = list.filter({ $0.dictType != .unknown })
        for item in cacheList {
            DDLogDebug("name:\(item.dictName) type:\(item.dictType) dataList:\(item.dataList)")
            setDictList(type: item.dictType, list: item.dataList)
        }
    }
}
