//
//  BrotherPrinterManager.swift
//  ERP
//
//  Created by wyman on 2025/5/6.
//

import Foundation
import UIKit
import BRLMPrinterKit
import MarkhorKit


class BrotherBRLMPrinterManager {
    
    static let shared = BrotherBRLMPrinterManager()
    
    private var communicationChannel: BRLMChannel?
    private var printerDriver: BRLMPrinterDriver?
    
    func printPDF(_ pdfUrl: URL,
                  channel: String = "192.168.1.239",
                  printModel: BRLMPrinterModel = .QL_810W,
                  count: Int = 1) {
        let brlChannel = BRLMChannel(wifiIPAddress: channel)
        
        let generateResult = BRLMPrinterDriverGenerator.open(brlChannel)
        guard generateResult.error.code == BRLMOpenChannelErrorCode.noError,
              let printerDriver = generateResult.driver else {
            ToastManager.showText("连接打印机失败，请重新选择打印机")
            DDLogDebug("Error - Open Channel: \(generateResult.error.code)")
            return
        }
        defer {
            printerDriver.closeChannel()
        }
        
        guard let printSettings = BRLMQLPrintSettings(defaultPrintSettingsWith: printModel)
        else {
            DDLogDebug("Error - Image file is not found.")
            return
        }
        
        printSettings.labelSize = .rollW29
        if channel == "192.168.1.239" {
//        if AppDebugger.shared.isDebug && channel == "192.168.1.239" {
            printSettings.labelSize = .dieCutW29H90
        }
        printSettings.autoCut = true
        printSettings.scaleMode = .fitPaperAspect
        printSettings.hAlignment = .left
        printSettings.printQuality = .best
        printSettings.numCopies = UInt(count)
        
        let printError = printerDriver.printPDF(with: pdfUrl, settings: printSettings)

        if printError.code != .noError {
            ToastManager.showText("打印失败:\(printError.errorDescription)")
            DDLogDebug("Error - Print Image: \(printError.code) \(printError.errorDescription)")
        } else {
            ToastManager.showText("打印成功")
            DDLogDebug("Success - Print Image")
        }
    }
    
}
