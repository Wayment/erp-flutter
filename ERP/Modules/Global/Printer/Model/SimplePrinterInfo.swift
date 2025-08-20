//
//  WifiPrinterInfo.swift
//  ERP
//
//  Created by wyman on 2025/5/21.
//

import Foundation
import SmartCodable
import SwiftyUserDefaults

struct WifiPrinterInfo: SmartCodable {
    var modelName: String = ""
    var channelInfo: String = ""
    var determinedModel: PrinterModel?
    
    static func save(_ info: WifiPrinterInfo) {
        Defaults[\.printerJson] = info.toJSONString()
    }
    static func getCache() -> WifiPrinterInfo? {
        guard let cacheJson = Defaults[\.printerJson] else {
            return nil
        }
        let model = WifiPrinterInfo.deserialize(from: cacheJson)
        return model
    }
}

extension PrinterItemData {
    func toWifiInfo() -> WifiPrinterInfo {
        var info = WifiPrinterInfo()
        info.modelName = modelName
        info.channelInfo = channelInfo
        info.determinedModel = determinedModel
        return info
    }
}

