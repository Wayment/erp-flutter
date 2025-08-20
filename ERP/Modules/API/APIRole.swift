//
//  APIRole.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 角色管理
class APIRole {
    
    /// 获取不同类型员工列表
    static func list(page: Int, roleName: String? = nil) -> Single<[UserRoleModel]> {
        var params = [String: Any]()
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        params["roleName"] = roleName
        let path = "/api/role/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 角色详情
    static func detail(_ roleId: Int) -> Single<UserRoleGrandModel> {
        let params = [String: Any]()
        let path = "/api/role/\(roleId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 角色数据权限字典
    static func dictData() -> Single<([CommonDictModel], [CommonDictModel], [CommonDictModel])> {
        let salesSignal = APICommonData.dictData(.bus_sales_data_scope)
        let priceSignal = APICommonData.dictData(.bus_price_column_scope)
        let goodsSignal = APICommonData.dictData(.bus_goods_data_scope)
        return Single.zip(salesSignal, priceSignal, goodsSignal)
    }
    
    /// 新增角色
    static func create(body: RoleBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/role"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改角色
    static func modify(body: RoleBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/role"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
}
