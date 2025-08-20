//
//  APIUploader.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

extension APIUploader {
    
    /// 上传单个图片
    static func imageUpload(_ image: UIImage)-> Single<String> {
        let path = "/common/uploadAliyun"
        return APIUploader.uploadImage(image, expectMaxSize: 0, uploadPath: path).map { json in
            return json["data"]["url"].stringValue
        }
    }
    
    /// 上传多个图片
    static func multiImageUpload(_ imageList: [UIImage])-> Single<[String]> {
        return Single.zip(imageList.map({ APIUploader.imageUpload($0) }))
    }
    
    /// 上传单个小视频
    static func videoUpload(_ fileUrl: URL)-> Single<String> {
        let path = "/common/uploadAliyun"
        return APIUploader.uploadFile(fileUrl: fileUrl, uploadPath: path, multipartParams: [:]).map { json in
            return json["data"]["url"].stringValue
        }
    }
    
}
