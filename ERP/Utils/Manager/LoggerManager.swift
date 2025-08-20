//
//  LoggerManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import Foundation
@_exported import CocoaLumberjack

public class LoggerManager {
    
    public static let shared = LoggerManager()
    
    public func setup() {
        #if DEBUG
        DDOSLogger.sharedInstance.logFormatter = VELogFormatter()
        DDLog.add(DDOSLogger.sharedInstance, with: .debug)
        #endif
        setupFileLogger()
    }
    
    func setupFileLogger() {
        // 保存日志
        let fileLogger: DDFileLogger = DDFileLogger()
        // log文件在24小时内有效，超过时间创建新log文件(默认值是24小时)
        fileLogger.rollingFrequency = 60 * 60 * 24
        // log文件的最大3M(默认值1M)
        fileLogger.maximumFileSize = 1024 * 1024 * 3
        // 最多保存7个log文件(默认值是5)
        fileLogger.logFileManager.maximumNumberOfLogFiles = 7
        // log文件夹最多保存20M(默认值是20M)
        fileLogger.logFileManager.logFilesDiskQuota = 1024 * 1024 * 20
        fileLogger.logFormatter = VELogFormatter()
        DDLog.add(fileLogger, with: .warning)
        DDLogInfo("logsDirectory:\(fileLogger.logFileManager.logsDirectory)")
    }
}

private let logLevelFlagMap: [UInt: String] = [
    DDLogFlag.verbose.rawValue: "verbose",
    DDLogFlag.debug.rawValue: "debug",
    DDLogFlag.info.rawValue: "info",
    DDLogFlag.warning.rawValue: "warning",
    DDLogFlag.error.rawValue: "error"
]

class VELogFormatter: NSObject, DDLogFormatter {
    func format(message logMessage: DDLogMessage) -> String? {
        let timeStr = Date().customDateFormat("yyyy/MM/dd HH:mm:ss.SSS")
        let fileName = logMessage.fileName
        let function = logMessage.function ?? ""
        let levelFlag = logLevelFlagMap[logMessage.flag.rawValue] ?? "unknown"
        return "Windoor_Logger: [\(timeStr)] [\(levelFlag)] [\(fileName)] [\(function)]:\n\(logMessage.message)"
    }
}
