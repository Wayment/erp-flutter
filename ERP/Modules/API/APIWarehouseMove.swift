//
//  APIWarehouseMove.swift
//  ERP
//
//  Created by wyman on 2025/4/7.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 商品移库
class APIWarehouseMove {
    
    /// 新增商品移库
    static func create(productIds: String, warehouseId: Int) -> Single<Any> {
        var params = [String: Any]()
        params["productIds"] = productIds
        params["targetWarehouseId"] = warehouseId
        let path = "/api/move"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 商品移库列表
    static func list(page: Int, name: String?) -> Single<[WarehouseMoveRecordModel]> {
        var params = [String: Any]()
        params["name"] = name
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        let path = "/api/move/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 商品移库还原
    static func revocate(_ moveId: Int) -> Single<Any> {
        var params = [String: Any]()
        params["erpWarehouseMoveId"] = moveId
        let path = "/api/move"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 获取商品移库详细信息
    static func detail(_ moveId: Int) -> Single<WarehouseMoveRecordModel> {
        let params = [String: Any]()
        let path = "/api/move/\(moveId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
}
