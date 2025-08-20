//
//  APIOrder.swift
//  ERP
//
//  Created by wyman on 2025/4/7.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 商品出库
class APIOrder {
    
    /// 商品出库
    static func create(body: OrderBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/order"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 出库记录
    static func list(page: Int, filterBody: OrderListFilterBody) -> Single<OrderGrandModel> {
        var body = filterBody
        body.page.pageNum = page
        let params = body.toFilterParams()
        let path = "/api/order/list"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 根据订单ID获取订单详细信息
    static func detail(orderId: Int) -> Single<OrderModel> {
        let params = [String: Any]()
        let path = "/api/order/\(orderId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 根据订单号获取订单详细信息
    static func detail(orderNum: String) -> Single<OrderModel> {
        let params = [String: Any]()
        let path = "/api/order/getInfo/\(orderNum)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 修改出库单
    static func modify(body: OrderBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/order"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 取消商品
    static func cancleGoods(_ goodsId: [Int], orderId: Int) -> Single<Any> {
        var params = [String: Any]()
        params["erpOrderId"] = orderId
        params["productId"] = goodsId.map(String.init).joined(separator: ",")
        let path = "/api/order/cancelProduct"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 取消出库单
    static func cancleOrder(_ orderId: Int) -> Single<Any> {
        var params = [String: Any]()
        params["erpOrderId"] = orderId
        let path = "/api/order/cancelOrder"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 根据订单ID获取订单操作日志
    static func logRecord(_ orderId: Int) -> Single<[RemoteLogModel]> {
        var params = [String: Any]()
        params["erpOrderId"] = orderId
        let path = "/api/log/orderLog"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
}
