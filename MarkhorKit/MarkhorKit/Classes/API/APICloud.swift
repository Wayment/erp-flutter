//
//  APICloud.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import UIKit
import Moya
import RxSwift
import Alamofire
import SwiftyJSON
import SmartCodable
import Kingfisher
import CocoaLumberjack

private let myProvider = MoyaProvider<MKTarget>(session: MKCloud.defaultAlamofireSession(),
                                                plugins: MKCloud.providerPlugins())

public extension MKCloud {
    static let userTokenInvalidNotification = Notification.Name(rawValue: "com.markhorkit.notification.name.usertoken.invalid")
}

public class MKCloud {

    fileprivate static func defaultAlamofireSession() -> Alamofire.Session {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = APIConfig.timeoutIntervalForRequest
        configuration.requestCachePolicy = .reloadIgnoringLocalCacheData
        let session = Alamofire.Session(configuration: configuration, startRequestsImmediately: false)
        return session
    }
    fileprivate static func providerPlugins() -> [PluginType] {
        var plugins: [PluginType] = []
        #if DEBUG
        let logConfig = NetworkLoggerPlugin.Configuration(logOptions: .verbose)
        let logPlugin = NetworkLoggerPlugin(configuration: logConfig)
        plugins.append(logPlugin)
        #endif
        return plugins
    }
    
    /// 用户token过期, 强制登出  ---》 应该搞个钩子
    static func handleRequestError(_ code: Int, request: MKRequest) {
        if MKErrorCodeType.userTokenInvalid.rawValue == code {
            NotificationCenter.default.post(name: MKCloud.userTokenInvalidNotification, object: code)
        }
    }

    public static func dataRequest(_ request: MKRequest) -> Single<Any> {
        // 上传请求需要检查参数
        if request.isUpload && request.isInValidParameters {
            return Single<Any>.create { single in
                single(.failure(MKError(codeType: .requestFail, description: "上传参数错误")))
                return Disposables.create()
            }
        }
        let target = MKTarget(request: request)
        var cacheRequest = request
        return Single<Any>.create { single in

            let cancellableToken = myProvider.request(target) { result in
                switch result {
                case let .success(response):
                    if (response.statusCode >= 200 && response.statusCode < 300), let json = try? JSON(data: response.data) {
                        if let code = json["code"].int {
                            if code >= 200 && code < 300 {
                                single(.success(json["data"].object))
                            } else {
                                let msg = json["msg"].string ?? "invalid message"
                                handleRequestError(code, request: request)
                                single(.failure(MKError(code: code, description: msg, infoJson: json)))
                            }
                        } else {
                            single(.success(json))
                        }
                    } else {
                        handleRequestError(response.statusCode, request: request)
                        single(.failure(MKError(code: response.statusCode)))
                    }
                case let .failure(error):
                    handleRequestError(error.errorCode, request: request)
                    single(.failure(MKError(code: error.errorCode, description: error.localizedDescription)))
                }
            }
            return Disposables.create {
                cancellableToken.cancel()
            }

        // 添加重试逻辑
        }.observe(on: MainScheduler.asyncInstance).retry { (errorObservable: Observable<NSError>) -> Observable<(Int)> in
            errorObservable.flatMap { (err) -> Observable<(Int)> in
                if cacheRequest.maxCustomRetryCount > 0 && cacheRequest.customRetryCount < cacheRequest.maxCustomRetryCount {
                    cacheRequest.customRetryCount += 1
                    let currentDelay: RxTimeInterval = .seconds(Int.random(in: cacheRequest.customRetryDelayRangeSecond))
                    DDLogDebug("自定义重试次数:\(cacheRequest.customRetryCount) 随机延迟:\(currentDelay)")
                    return Observable.timer(currentDelay, scheduler: MainScheduler.asyncInstance)
                }
                throw err
            }
        }
    }

    public static func jsonRequest(_ request: MKRequest) -> Single<JSON> {
        return MKCloud.dataRequest(request).map { data in
            return JSON(data)
        }
    }

    public static func objectRequest<T: SmartCodable>(_ request: MKRequest) -> Single<T> {
        return MKCloud.jsonRequest(request).map { json in
            let dict: [String: Any] = json.dictionaryObject ?? [:]
            guard let obj = T.deserialize(from: dict) else {
                throw MKError(codeType: .requestFail, description: "json转模型失败")
            }
            return obj
        }
    }

    public static func objectListRequest<T: SmartCodable>(_ request: MKRequest, listParam: String = "list") -> Single<[T]> {
        
        return MKCloud.jsonRequest(request).map { json in
            if let distArray = json.arrayObject {
                if let objs = [T].deserialize(from: distArray) {
                    return objs
                }
                return []
            } else {
                let arrayObject = json[listParam].arrayObject
                if let objs = [T].deserialize(from: arrayObject) {
                    return objs
                }
                return []
            }
        }
    }

    public static func downloadImage(_ imageUrl: URL?) -> Single<UIImage> {
        return Single<UIImage>.create { single in
            guard let url = imageUrl else {
                single(.failure(MKError(codeType: .downloadFail, description: "无效的图片地址")))
                return Disposables.create()
            }
            KingfisherManager.shared.downloader.downloadImage(with: url) { result in
                switch result {
                case .success(let value):
                    single(.success(value.image))
                case .failure(let err):
                    DDLogError("err:\(err.localizedDescription)")
                    single(.failure(MKError(codeType: .downloadFail, description: "下载图片出错")))
                }
            }
            return Disposables.create()
        }

    }
}
