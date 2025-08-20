//
//  APIGoods.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 商品管理
class APIGoods {
    
    /// 新增商品需要的字典
    static func dictData() -> Single<([CommonDictModel], [CommonDictModel], [CommonDictModel], [CommonDictModel], [CommonDictModel])> {
        let salesSignal = APICommonData.dictData(.business_product_source)
        let priceSignal = APICommonData.dictData(.business_product_type)
        let goodsSignal = APICommonData.dictData(.business_product_fineness)
        let attachmentSignal = APICommonData.dictData(.bus_attachment)
        let statusSignal = APICommonData.dictData(.business_product_status)
        return Single.zip(salesSignal, priceSignal, goodsSignal, attachmentSignal, statusSignal)
    }
    
    /// 新增商品管理
    static func create(body: GoodsBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/product"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改商品
    static func modify(body: GoodsBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/product"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 商品列表
    static func list(page: Int, filterBody: GoodsListFilterBody?) -> Single<GoodsListGrandModel> {
        var params = [String: Any]()
        if let filterBody {
            params = filterBody.toFilterParams()
        }
        params["pageNum"] = page
        if let pageSize = filterBody?.localLimitPageSize {
            params["pageSize"] = pageSize
        } else {
            params["pageSize"] = APIConfig.pageSize
        }
        
        var path = "/api/product/list"
        if let filterBody, filterBody.localIsOnlyOn {
            path = "/api/product/listPutoff"
        }
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 编辑详情
    static func editDetail(_ goodsId: Int) -> Single<GoodsModel> {
        let params = [String: Any]()
        let path = "/api/product/getUpdateInfo/\(goodsId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }

    /// 可读详情
    static func readDetail(_ goodsId: Int) -> Single<GoodsModel> {
        let params = [String: Any]()
        let path = "/api/product/\(goodsId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 扫码获取商品管理详细信息
    static func pringDetail(_ pringId: String) -> Single<GoodsModel> {
        let params = [String: Any]()
        let path = "/api/product/scan/\(pringId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 商品列表
    static func batchList(page: Int,
                          bathType: GoodsBatchType,
                          filterBody: GoodsListFilterBody?) -> Single<GoodsListGrandModel> {
        var params = [String: Any]()
        if let filterBody {
            params = filterBody.toFilterParams()
        }
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        
        var path = ""
        switch bathType {
        case .puton:
            path = "/api/product/listPuton"
        case .putoff:
            path = "/api/product/listPutoff"
        case .lock:
            path = "/api/product/listLock"
        case .unlock:
            path = "/api/product/listUnlock"
        case .price:
            path = "/api/product/listPrice"
        }
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    
    /// 批量操作
    static func batchStatus(_ type: GoodsBatchType, itemList: [GoodsBatchItemBody]) -> Single<Any> {
        let body = GoodsBatchBody(productList: itemList)
        let params = body.toDictionary()
        var path = ""
        switch type {
        case .puton:
            path = "/api/product/puton"
        case .putoff:
            path = "/api/product/putoff"
        case .lock:
            path = "/api/product/lock"
        case .unlock:
            path = "/api/product/unlock"
        case .price:
            path = "/api/product/price"
        }
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改价格
    static func modifyPrice(_ id: Int, type: GoodsPriceType, price: String) -> Single<Any> {
        var itemBody = GoodsBatchItemBody()
        itemBody.erpProductId = id
        switch type {
        case .salesPrice:
            itemBody.salesPrice = price
        case .costPrice:
            itemBody.costPrice = price
        case .tradePrice:
            itemBody.tradePrice = price
        case .counterPrice:
            itemBody.counterPrice = price
        }
        return batchStatus(.price, itemList: [itemBody])
    }
    
    /// 商品操作日志
    static func logList(page: Int, goodsId: Int, type: RemoteLogOperType) -> Single<[RemoteLogModel]> {
        var params = [String: Any]()
        params["erpProductId"] = goodsId
        params["operType"] = type.rawValue
        params["pageNum"] = page
        params["pageSize"] = APIConfig.pageSize
        let path = "/api/log/productLog"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 打印商品
    static func printDetail(_ goodsId: Int) -> Single<Any> {
        let params = [String: Any]()
        let path = "/api/product/print/\(goodsId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
}

