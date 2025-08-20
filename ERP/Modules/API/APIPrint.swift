//
//  APIPrint.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 打印
class APIPrint {
    
    /// 标签模板新增初始化
    static func tickerInit() -> Single<PrintTicketConfigModel> {
        let params = [String: Any]()
        let path = "/api/pringTag/init"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 标签打印模板列表
    static func tickerList() -> Single<[PrintTicketModel]> {
        var params = [String: Any]()
        params["pageNum"] = 1
        params["pageSize"] = 100
        let path = "/api/pringTag/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 新增标签打印模板
    static func createTicker(body: PrintTickerBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/pringTag"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改标签打印模板
    static func modifyTicker(body: PrintTickerBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/pringTag"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 删除标签打印模板
    static func deleteTicker(_ tickerId: Int) -> Single<Any> {
        let params = [String: Any]()
        let path = "/api/pringTag/\(tickerId)"
        let request = MKRequest(method: .delete, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 获取标签打印模板详细信息
    static func tickerDetail(_ tickerId: Int) -> Single<PrintTicketModel> {
        let params = [String: Any]()
        let path = "/api/pringTag/\(tickerId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 获取销售单打印模板详细信息
    static func receiptDetail() -> Single<PrintReceiptModel> {
        let params = [String: Any]()
        let path = "/api/pringTag/salesPrint"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }

    /// 修改销售单打印模板
    static func modifyReceipt(bottomUrl: String?, topUrl: String?) -> Single<Any> {
        var params = [String: Any]()
        params["bottomUrl"] = bottomUrl
        params["topUrl"] = topUrl
        let path = "/api/pringTag/salesEdit"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 商品标签打印模板列表
    static func goodsTicker(_ goodsId: Int) -> Single<[GoodsPrintItemModel]> {
        let params = [String: Any]()
        let path = "/api/product/print/\(goodsId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 打印订单
    static func orderDetail(_ orderId: Int) -> Single<OrderPrintModel> {
        var params = [String: Any]()
        params["erpOrderId"] = orderId
        let path = "/api/order/print"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
}
