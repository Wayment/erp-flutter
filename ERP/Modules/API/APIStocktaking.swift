//
//  APIStocktaking.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 库存盘点
class APIStocktaking {
    
    /// 正常盘点
    static func stocktaking(_ stocktakingId: Int,
                            pdNum: Int,
                            remark: String?) -> Single<StocktakingItemModel> {
        var params = [String: Any]()
        params["erpStocktakingDetailId"] = stocktakingId
        params["pdNum"] = pdNum
        params["remark"] = remark
        let path = "/api/stocktaking/pd"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 结束库存盘点
    static func end(_ stocktakingId: Int, isShowWarn: Bool) -> Single<Any> {
        var params = [String: Any]()
        params["erpStocktakingId"] = stocktakingId
        /// 是否是弹出二次确认提示，1：未。2：已弹。不传默认为1
        /// {"msg":"当前尚有未盘点的商品，结束将自动进行盘亏","code":601}
        params["type"] = isShowWarn ?  "2" : "1"
        let path = "/api/stocktaking"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 新增库存盘点
    static func create(ids: String, isLock: Bool) -> Single<Any> {
        var params = [String: Any]()
        params["stocktakingWarehouseIds"] = ids
        params["isLock"] = isLock ? "1" : "2"
        let path = "/api/stocktaking"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 库存盘点任务列表
    static func taskList(page: Int,
                         status: StocktakingStatus?,
                         names: String?) -> Single<[StocktakingRecordModel]> {
        var params = [String: Any]()
        params["status"] = status?.rawValue
        params["stocktakingWarehouseNames"] = names
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        let path = "/api/stocktaking/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    
    /// 库存盘点任务明细列表
    static func statusItemList(_ stocktakingId: Int,
                               page: Int,
                               status: StocktakingTaskStatus,
                               warehouseId: String?) -> Single<StocktakingRecordModel> {
        var params = [String: Any]()
        params["erpStocktakingId"] = stocktakingId
        params["status"] = status.rawValue
        params["warehouseId"] = warehouseId
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        let path = "/api/stocktaking/listDetail"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 搜索/扫码盘点任务明细列表
    static func searchItemList(page: Int,
                               stocktakingId: Int,
                               type: StocktakingSearchScopeType,
                               keyWord: String?,
                               goodsId: Int?) -> Single<[StocktakingItemModel]> {
        var params = [String: Any]()
        params["erpStocktakingId"] = stocktakingId
        params["keyWord"] = keyWord
        /// 范围，1：盘点任务内。2盘点任务外.3扫码盘点
        params["type"] = type.rawValue
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        params["erpProductId"] = goodsId
        let path = "/api/stocktaking/searchDetail"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }

    
    /// 搜索盘点/扫码盘点
    static func searchStocktaking(_ goodsId: Int,
                                  stocktakingId: Int,
                                  pdNum: Int,
                                  remark: String?) -> Single<[WarehouseModel]> {
        var params = [String: Any]()
        params["erpProductId"] = goodsId
        params["erpStocktakingId"] = stocktakingId
        params["pdNum"] = pdNum
        params["remark"] = remark
        let path = "/api/stocktaking/searchPd"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 可盘点仓库列表
    static func warehouseList(_ warehouseName: String?) -> Single<StocktakingWarehouseListModel> {
        var params = [String: Any]()
        params["warehouseName"] = warehouseName
        let path = "/api/stocktaking/listWarehouse"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 当前盘点任务可筛选的仓库
    static func warehouseListInTask(_ stocktakingId: Int) -> Single<[WarehouseModel]> {
        var params = [String: Any]()
        params["erpStocktakingId"] = stocktakingId
        let path = "/api/stocktaking/warehouse"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
}
