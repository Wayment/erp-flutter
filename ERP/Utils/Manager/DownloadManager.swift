//
//  DownloadManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import Tiercel

class DownloadManager: NSObject {

    static let shared = DownloadManager()

    ///  每一个manager对应一个下载目录
    lazy var fileSession: SessionManager = {
        var config = SessionConfiguration()
        config.allowsCellularAccess = true
        return SessionManager("FileSession", configuration: config)
    }()

}
