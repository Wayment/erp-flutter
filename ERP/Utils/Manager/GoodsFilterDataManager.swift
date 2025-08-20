//
//  GoodsFilterDataManager.swift
//  ERP
//
//  Created by wyman on 2025/3/29.
//

import Foundation
import MarkhorKit
import RxSwift

/// 商品管理筛选所需参数
class GoodsFilterDataManager: NSObject {
    
    static let shared = GoodsFilterDataManager()
    
    /// 仓库
    var warehouseList: [CommonDictModel] = []
    /// 品牌
    var brandList: [CommonDictModel] = []
    /// 分类
    var categoryList: [CommonDictModel] = []
    
    func loadData() {
        let warehouseSingle = APICommonData.warehouseList()
        let brandSingle = APICommonData.brandList(nil, isHot: true)
        let categorySingle = APICommonData.categoryList(isHot: true)

        Single.zip(warehouseSingle, brandSingle, categorySingle).subscribe {[weak self] data in
            let (wareList, brandList, cateList) = data
            self?.warehouseList = wareList.map({ $0.toDictModelWithStock() })
            self?.brandList = brandList.map({ $0.toDictModel() })
            self?.categoryList = cateList.map({ $0.toDictModel() })
        } onFailure: { err in
            DDLogDebug("\(err.toastText)")
        }.disposed(by: rx.disposeBag)
    }
    
    func dictListPartType(_ type: GoodsListPartFilterType) -> [CommonDictModel] {
        switch type {
        case .warehouse:
            return warehouseList
        case .status:
            return CommonDataManager.shared.getDictList(type: .business_product_status)
        case .source:
            return CommonDataManager.shared.getDictList(type: .business_product_source)
        case .brand:
            return brandList
        case .category:
            return categoryList
        }
    }
    
    func dictListForFullType(_ type: GoodsListFullFilterType) -> [CommonDictModel] {
        switch type {
        case .brand:
            return brandList
        case .category:
            return categoryList
        case .source:
            return CommonDataManager.shared.getDictList(type: .business_product_source)
        case .goodsStatus:
            return CommonDataManager.shared.getDictList(type: .business_product_status)
        case .lockStatus:
            return []
        case .businessStatus:
            return []
        case .goodsType:
            return CommonDataManager.shared.getDictList(type: .business_product_type)
        case .goodsLevel:
            return CommonDataManager.shared.getDictList(type: .business_product_fineness)
        case .salesChannel:
            return CommonDataManager.shared.getDictList(type: .business_reservation_channel)
        case .salesType:
            return CommonDataManager.shared.getDictList(type: .business_sales_type)
        default:
            return []
        }
    }
    
}


extension WarehouseModel {
    func toDictModelWithStock() -> CommonDictModel {
        var model = CommonDictModel()
        model.dictValue = "\(erpWarehouseId)"
        model.dictLabel = "\(warehouseName)（\(stockNum)）"
        return model
    }
    func toDictModel() -> CommonDictModel {
        var model = CommonDictModel()
        model.dictValue = "\(erpWarehouseId)"
        model.dictLabel = "\(warehouseName)"
        return model
    }
}

extension GoodsBrandModel {
    func toDictModel() -> CommonDictModel {
        var model = CommonDictModel()
        model.dictValue = "\(erpBrandId)"
        model.dictLabel = "\(brandName)（\(erpBrandId)）"
        return model
    }
}

extension GoodsCategoryModel {
    func toDictModel() -> CommonDictModel {
        var model = CommonDictModel()
        model.dictValue = "\(erpCategoryId)"
        model.dictLabel = categoryName
        return model
    }
}
