//
//  PrinterListViewModel.swift
//  Brother Print SDK Demo
//
//  Created by Brother Industries, Ltd. on 2023/1/29.
//

import BRLMPrinterKit
import Foundation
import MarkhorKit

class PrinterListViewModel: NSObject, ObservableObject {
    var channelType: BRLMChannelType?
    var isSearching: Bool = false
    var printerInfoList: [DiscoveredPrinterInfo] = []
    var typeName = ""
    var printerSearcher: IPrinterSearcher?

    func setChannelType(type: InterfaceType) {
        self.typeName = type.name
        switch type {
        case .network:
            channelType = BRLMChannelType.wiFi
        case .bluetooth:
            channelType = BRLMChannelType.bluetoothMFi
        case .ble:
            channelType = BRLMChannelType.bluetoothLowEnergy
        }
    }

    // Start searching for printers
    func startSearch(callback: @escaping (_ list: [DiscoveredPrinterInfo], _ error: String?) -> ()) {
        self.printerInfoList = []
        isSearching = true
        let searcher = fetchPrinterSearcher()
        searcher?.start(callback: { error, list in
            if let list = list {
                DDLogDebug("搜索到设备数量:\(list.count)")
                self.printerInfoList.append(contentsOf: list)
                callback(self.printerInfoList, nil)
            } else if let error = error {
                self.isSearching = false
                callback(self.printerInfoList, error)
            }
        })
    }

    // Stop searching for printers
    func stopSearch() {
        isSearching = false
        printerSearcher?.cancel()
    }

    private func fetchPrinterSearcher() -> IPrinterSearcher? {
        guard printerSearcher == nil else { return printerSearcher }
        var target: IPrinterSearcher?
        if let channelType = channelType {
            switch channelType {
            case .bluetoothMFi: target = BluetoothPrinterSearcher()
            case .wiFi: target = NetPrinterSearcher()
            case .bluetoothLowEnergy: target = BLEPrinterSearcher()
            @unknown default:
                break
            }
            printerSearcher = target
        }
        return target
    }

    
    func infoForPrinterItemData(item: UUID) -> DiscoveredPrinterInfo? {
        return printerInfoList.first(where: {
            return $0.code == item
        })
    }

}

extension BRLMPrinterSearchErrorCode {
    var name: String {
        switch self {
        case .noError:
            return "noError"
        case .canceled:
            return "canceled"
        case .alreadySearching:
            return "alreadySearching"
        case .unsupported:
            return "unsupported"
        case .unknownError:
            return "unknownError"
        @unknown default:
            return "unknownError"
        }
    }
}
