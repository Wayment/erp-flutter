//
//  APILog.swift
//  ERP
//
//  Created by wyman on 2025/4/19.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

class APILog {
    
    /// 商品日志列表
    static func goodsList(page: Int, goodsName: String?, date: Date?) -> Single<[RemoteLogModel]> {
        var params = [String: Any]()
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        params["productName"] = goodsName
        params["operTime"] = date?.customDateFormat("yyyy-MM-dd")
        let path = "/api/log/productLog/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 订单日志列表
    static func orderList(page: Int, operMsg: String?, date: Date?) -> Single<[RemoteLogModel]> {
        var params = [String: Any]()
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        params["operMsg"] = operMsg
        params["operTime"] = date?.customDateFormat("yyyy-MM-dd")
        let path = "/api/log/orderLog/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
}
