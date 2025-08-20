//
//  APIUploader.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/25.
//

import UIKit
import RxSwift
import Alamofire
import SwiftyJSON
import SmartCodable
import CocoaLumberjack

public class APIUploader {

    private static func uploadData(data: Data,
                                   fileName: String,
                                   uploadPath: String,
                                   multipartParams: [String: String]?) -> Single<Any> {
        return Single<Any>.create { single in
            let urlString = APIConfig.baseServerUrl() + uploadPath
            let headers = HTTPHeaders(APIConfig.buildHeader())
            Alamofire.AF.upload(multipartFormData: { multipart in
                let customParams = multipartParams ?? [String: String]()
                DDLogDebug("upload Data url:\(urlString)\nmultipartParams:\(customParams.consolePrinted())")
                multipart.append(data, withName: "file", fileName: fileName)
                for (key, str) in customParams {
                    if let data = str.data(using: .utf8) {
                        multipart.append(data, withName: key)
                    }
                }
            }, to: urlString, method: .post, headers: headers).uploadProgress(queue: .main) { progress in
                DDLogDebug("upload progress:\(progress)")
            }.responseData { result in
                switch result.result {
                case let .success(data):
                    let json = JSON(data)
                    DDLogDebug("upload response:\(json)")
                    let code: Int =  json["code"].intValue
                    if (code >= 200 && code < 300) {
                        single(.success(json))
                    } else {
                        let description = json["msg"].string ?? "upload failed"
                        single(.failure(MKError(codeType: .uploadFail, description: description)))
                        DDLogError("上传失败：json:\(json)")
                    }
                case let .failure(err):
                    single(.failure(err))
                    DDLogError("上传失败 err:\(err)")
                }
            }
            return Disposables.create()
        }
    }

    private static func _jsonResponse(data: Data,
                                      fileName: String,
                                      uploadPath: String,
                                      multipartParams: [String: String]?) -> Single<JSON> {
        return APIUploader.uploadData(data: data, fileName: fileName, uploadPath: uploadPath, multipartParams: multipartParams).map { data in
            return JSON(data)
        }
    }

    // 小文件上传
    public static func uploadFile(fileUrl: URL,
                                  uploadPath: String,
                                  multipartParams: [String: String]) -> Single<JSON> {
        guard let data = try? Data(contentsOf: fileUrl) else {
            return Single<JSON>.create { single in
                single(.failure(MKError(codeType: .invalidFile, description: "读取文件数据失败")))
                return Disposables.create()
            }
        }
        return APIUploader._jsonResponse(data: data, fileName: fileUrl.lastPathComponent, uploadPath: uploadPath, multipartParams: multipartParams)
    }

    // 图片上传
    public static func uploadImage(_ image: UIImage,
                                    expectMaxSize: Int,
                                    uploadPath: String,
                                    multipartParams: [String: String]? = nil,
                                    fileName: String = Date().uniqueFileName("jpg")) -> Single<JSON> {
        
        return compressionImage(image, expectMaxSize: expectMaxSize).flatMap { imageData in
            return APIUploader._jsonResponse(data: imageData, fileName: fileName, uploadPath: uploadPath, multipartParams: multipartParams)
        }
        
    }
    
    static func compressionImage(_ image: UIImage, expectMaxSize: Int) -> Single<Data> {
        
        return Single<Data>.create { single in
            
            MKGlobalAsync {
                guard var imageData = image.jpegData(compressionQuality: 0.8) else {
                    MKMainAsync {
                        single(.failure(MKError(codeType: .invalidData, description: "转换图片数据出错")))
                    }
                    return
                }
                if imageData.count > expectMaxSize {
                    if let smallData = image.jpegData(compressionQuality: 0.6) {
                        imageData = smallData
                    }
                }
                if imageData.count > expectMaxSize {
                    if let smallData = image.jpegData(compressionQuality: 0.4) {
                        imageData = smallData
                    }
                }
                if imageData.count > expectMaxSize {
                    MKMainAsync {
                        single(.failure(MKError(codeType: .invalidData, description: "图片大小超出限制")))
                    }
                    return
                }
                MKMainAsync {
                    single(.success(imageData))
                }
            }

            return Disposables.create()
        }
    }

}
