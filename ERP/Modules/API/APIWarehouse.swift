//
//  APIWarehouse.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON


extension WarehouseFilterType {
    var askparam: String? {
        switch self {
        case .none:     return ""
        case .amount:   return "stockNum"
        case .month:    return "inputNum"
        case .cost:     return "costPrice"
        }
    }
}

/// 仓库管理
class APIWarehouse {
    
    /// 新增仓库
    static func create(body: WarehouseBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/warehouse"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 仓库权限字典
    static func dictData() -> Single<([CommonDictModel], [CommonDictModel])> {
        let deptSignal = APICommonData.dictData(.bus_warehouse_dept)
        let typeSignal = APICommonData.dictData(.bus_warehouse_type)
        return Single.zip(deptSignal, typeSignal)
    }
    
    /// 修改仓库管理
    static func modify(body: WarehouseBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/warehouse"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 仓库管理列表
    static func list(page: Int, orderType: WarehouseFilterType?, isAsc: Bool?, searchName: String?) -> Single<[WarehouseModel]> {
        var params = [String: Any]()
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        if let orderType, let isAsc, orderType != .none {
            params["orderByColumn"] = orderType.rawValue
            // 倒序desc/descending ;正序 asc/ascending
            params["isAsc"] = isAsc ? "asc" : "desc"
        }
        if let name = searchName, !name.isEmpty {
            params["warehouseName"] = name
        }
        let path = "/api/warehouse/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 详情
    static func detail(_ warehouseId: Int) -> Single<WarehouseModel> {
        let params = [String: Any]()
        let path = "/api/warehouse/\(warehouseId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 删除仓库管理
    static func delete(_ id: Int) -> Single<Any> {
        let path = "/api/warehouse/\(id)"
        let request = MKRequest(method: .delete, path: path, parameters: nil)
        return MKCloud.dataRequest(request)
    }
}
