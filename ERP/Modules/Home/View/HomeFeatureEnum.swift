//
//  HomeFeatureEnum.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import Foundation

enum HomeFeatureType: CaseIterable {
    case goodsEditor
    case goodsImport
    case goodsExport
    
    case specMove
    case changeLog
    case specStatic
    case specEditor
    case printSetting
    case goodsBook
    case exportLog
    
    var title: String {
        switch self {
        case .goodsEditor:  return "商品管理"
        case .goodsImport:  return "商品入库"
        case .goodsExport:  return "商品出库"

        case .specMove:     return "商品移库"
        case .changeLog:    return "修改记录"
        case .specStatic:   return "库存盘点"
        case .specEditor:   return "仓库管理"
        case .printSetting: return "打印设置"
        case .goodsBook:    return "商品预定"
        case .exportLog:    return "出库记录"
        }
    }
    
    var iconName: String {
        switch self {
        case .goodsEditor:  return "home_goods_manager"
        case .goodsImport:  return "home_goods_put"
        case .goodsExport:  return "home_goods_out"
            
        case .specMove:     return "home_feature_specmove"
        case .changeLog:    return "home_feature_changelog"
        case .specStatic:   return "home_feature_specstatic"
        case .specEditor:   return "home_feature_specmanager"
        case .printSetting: return "home_feature_printsetting"
        case .goodsBook:    return "home_feature_goodsbook"
        case .exportLog:    return "home_feature_outlog"
        }
    }
}
