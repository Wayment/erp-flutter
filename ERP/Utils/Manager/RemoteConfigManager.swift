//
//  RemoteConfigManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
import MarkhorKit
import Kingfisher

class RemoteConfigManager: NSObject {
    
    static let shared = RemoteConfigManager()
    
    
    func necessaryLoadData() {
        CommonDataManager.shared.reloadDictData()
    }
    
    func delayLoadData() {
        guard !AppDebugger.shared.isDebug else { return }
    }
}

