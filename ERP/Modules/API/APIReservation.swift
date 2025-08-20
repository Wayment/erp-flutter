//
//  APIReservation.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 预订单
class APIReservation {
    
    /// 新增商品预定单
    static func create(body: ReservationBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/reservation"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改商品预定单
    static func modify(body: ReservationBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/reservation"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 取消预定单
    static func delete(_ erpReservationId: Int) -> Single<Any> {
        let params = [String: Any]()
        let path = "/api/reservation/\(erpReservationId)"
        let request = MKRequest(method: .delete, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 商品列表
    static func list(page: Int, status: ReservationStatus, name: String?) -> Single<ReservationGrandModel> {
        var params = [String: Any]()
        params["status"] = status.rawValue
        params["productName"] = name
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        let path = "/api/reservation/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 详情
    static func detail(_ erpReservationId: Int) -> Single<ReservationModel> {
        let params = [String: Any]()
        let path = "/api/reservation/\(erpReservationId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
}
