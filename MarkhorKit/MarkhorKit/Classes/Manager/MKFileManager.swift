//
//  MKFileManager.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/2.
//

import Foundation
import CocoaLumberjack

public class MKFileManager: NSObject {
    
    public static func documentPath() -> String {
        let urlForDocument = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
        let url = urlForDocument[0]
        return url
    }

    public static func cachePath() -> String {
        let urlForDocument = NSSearchPathForDirectoriesInDomains(.cachesDirectory, .userDomainMask, true)
        let url = urlForDocument[0]
        return url
    }

    public static func libraryPath() -> String {
        let urlForDocument = NSSearchPathForDirectoriesInDomains(.libraryDirectory, .userDomainMask, true)
        let url = urlForDocument[0]
        return url
    }

    public static func deleteFile(with filePath: String) {
        if FileManager.default.fileExists(atPath: filePath) {
            try? FileManager.default.removeItem(atPath: filePath)
        }
    }

    public static func folderSizeAtPath(folderPath: String) -> CGFloat {
        if folderPath.count == 0 {
            return 0
        }

        guard FileManager.default.fileExists(atPath: folderPath) else {
            return 0
        }

        var fileSize: CGFloat = 0.0
        do {

            let files = try FileManager.default.contentsOfDirectory(atPath: folderPath)
            for file in files {
                let path = "\(folderPath)/\(file)"
                var isDirectory: ObjCBool = false
                FileManager.default.fileExists(atPath: path, isDirectory: &isDirectory)
                var size: CGFloat = 0.0
                if isDirectory.boolValue {
                    let directorySize = folderSizeAtPath(folderPath: path)
                    size = directorySize
                } else {
                    size = getFileSize(atPath: path)
                }
                fileSize += size
            }
        } catch {
        }

        return fileSize
    }

    /// 获取单个文件的大小
    public static func getFileSize(atPath filePath: String) -> CGFloat {
        guard FileManager.default.fileExists(atPath: filePath) else {
            return 0
        }
        guard let dict = try? FileManager.default.attributesOfItem(atPath: filePath) as NSDictionary else {
            return 0
        }
        return CGFloat(dict.fileSize())
    }

    public static func sizeDescription(size: CGFloat) -> String {
        if size < 1024.0 {
            return  String.init(format: "%.2fB", size * 1.0)
        } else if size >= 1024.0 && size < (1024.0*1024.0) {
            return  String.init(format: "%.2fKB", size/1024.0)
        } else if size >= (1024.0*1024.0) && size < (1024.0*1024.0*1024.0) {
            return  String.init(format: "%.2fMB", size/(1024.0*1024.0))
        } else {
            return  String.init(format: "%.2fGB", size/(1024.0*1024.0*1024.0))
        }
    }
    
    public static func clearCache(completion: (() -> ())?) {
        MKGlobalAsync {
            let cachePath = MKFileManager.cachePath()
            guard let filePathArray = try? FileManager.default.contentsOfDirectory(atPath: cachePath) else {
                MKMainAsync {
                    completion?()
                }
                return
            }
            for file in filePathArray {
                let filePath = cachePath.appending("/\(file)")
                try? FileManager.default.removeItem(atPath: filePath)
            }
            MKMainAsync {
                completion?()
            }
        }
    }
    
    /// 判断文件是否重复，重复则添加累积数字命名
    public static func increaseFilePath(_ path: String) -> String {
        var aimUrlString = path
        let aimPath = path.toFileUrl
        let inDirectory = (path as NSString).deletingLastPathComponent
        var fullName = aimPath.lastPathComponent
        var nameIndex: Int = 1
        while FileManager.default.fileExists(atPath: aimUrlString) {
            let _fileName = aimPath.deletingPathExtension().lastPathComponent
            let _fileExt = aimPath.pathExtension
            fullName = "\(_fileName)(\(nameIndex))"
            if !_fileExt.isEmpty {
                fullName = "\(fullName).\(_fileExt)"
            }
            aimUrlString = inDirectory + "/" + fullName
            nameIndex += 1
        }
        return aimUrlString
    }
    
    /// 复制一个文件，到目标位置
    public static func copyFile(sourceUrl: String, targetUrl: String) {
        let fileManager = FileManager.default
        if fileManager.fileExists(atPath: targetUrl) {
            try? fileManager.removeItem(atPath: targetUrl)
        }
        try? fileManager.copyItem(atPath: sourceUrl, toPath: targetUrl)
    }
    
    public static func writeData(with data: Data, filePath: String) {
        if filePath.count == 0 {
            return
        }
        directoryCheck(filePath: filePath) { exist in
            if !exist { return }
            do {
                try data.write(to: URL(fileURLWithPath: filePath), options: [.atomic])
            } catch {
                DDLogWarn("write data failed")
            }
        }
    }

    static func directoryCheck(filePath: String, completed: (Bool) -> Void) {
        let directoryPath = (filePath as NSString).deletingLastPathComponent
        if FileManager.default.fileExists(atPath: directoryPath) {
            completed(true)
        } else {
            do {
                try FileManager.default.createDirectory(at: URL(fileURLWithPath: directoryPath), 
                                                        withIntermediateDirectories: true,
                                                        attributes: nil)
                completed(true)
            } catch {
                DDLogWarn("create directory failed")
                completed(false)
            }
        }
    }
}

