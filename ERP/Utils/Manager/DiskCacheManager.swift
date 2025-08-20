//
//  DiskCacheManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import MarkhorKit
import Kingfisher

class DiskCacheManager {
    
    static let shared = DiskCacheManager()
    
    var diskCacheSize: UInt = 0
    
    /// 计算缓存
    func calculateDiskCache(completion: @escaping ((_ size: UInt) -> ())) {
        ImageCache.default.calculateDiskStorageSize { result in
            switch result {
            case .success(let size):
                completion(size)
                self.diskCacheSize = size
            case .failure(_):
                self.diskCacheSize = 0
                completion(0)
            }
        }
    }
    
    /// 清理缓存
    func clearDiskCache(completion: @escaping (() -> ())) {
        ImageCache.default.clearDiskCache {
            self.diskCacheSize = 0
            completion()
        }
    }
}
