//
//  DocumentPickerManager.swift
//  VillageModule
//
//  Created by Wyman on 2024/6/20.
//

import UIKit
import MobileCoreServices
import CocoaLumberjack

// https://developer.apple.com/library/archive/documentation/Miscellaneous/Reference/UTIRef/Articles/System-DeclaredUniformTypeIdentifiers.html#//apple_ref/doc/uid/TP40009259
public enum DocumentPickerType {
    case none
    case audio(extengsions: [String]?)
    case pdf
    case word
    case excel
    case ppt
    case ofd(extengsions: [String]?)
    case hwp(extengsions: [String]?)
    case caj(extengsions: [String]?)

    fileprivate var examples: [String] {
        switch self {
        case .none:
            return ["public.data"]
        case .audio:
            return [kUTTypeAudio as String]
        case .pdf:
            return [kUTTypePDF as String]
        case .word:
            return ["com.microsoft.word.doc", "com.microsoft.word.docx", "org.openxmlformats.wordprocessingml.document"]
        case .excel:
            return ["com.microsoft.excel.xls", "com.microsoft.excel.xlsx", "org.openxmlformats.spreadsheetml.sheet"]
        case .ppt:
            return ["com.microsoft.powerpoint.​ppt", "org.openxmlformats.presentationml.presentation"]
        case .ofd:
            return ["public.data"]
        case .hwp:
            return ["public.data"]
        case .caj:
            return ["public.data"]
        }
    }
}

public class DocumentPickerManager: NSObject {

    public static let shared = DocumentPickerManager()

    private var lastSelectedUrl: URL?
    private var directory: String = ""
    private var completeBlock: ((_ path: String) -> Void)?
    private var pickerType: DocumentPickerType = .none

    public func importDocument(type: DocumentPickerType, directory: String, supportExtensions: [String]? = nil, completeBlock: @escaping ((_ path: String) -> Void)) {
        guard let currentVC = UIViewController.mk.current() else { return }
        pickerType = type
        DDLogDebug("导入文件")
        lastSelectedUrl = nil
        self.directory = directory
        self.completeBlock = completeBlock
        let documentTypes = type.examples
        let documentPickerViewController = UIDocumentPickerViewController(documentTypes: documentTypes, in: .open)
        documentPickerViewController.delegate = self
        currentVC.present(documentPickerViewController, animated: true)
    }

    private func copyFile(url: URL) {
        MKGlobalAsync {
            DDLogDebug("didPickDocumentsAt：\(url)")

            // 不支持过滤的文件类型
            switch self.pickerType {
            case .audio(let extengsions), .ofd(let extengsions), .hwp(let extengsions), .caj(let extengsions):
                if let exts = extengsions, exts.count > 0, !exts.contains(url.pathExtension.lowercased()) {
                    MKMainAsync {
                        ToastManager.showText("请选择正确格式的文件")
                    }
                    return
                }
            default:
                break
            }

            var aimUrlString = self.directory + "/" + url.lastPathComponent
            aimUrlString = MKFileManager.increaseFilePath(aimUrlString)
            DDLogDebug("originUrl: \(url.absoluteString)\nsaveUrl: \(aimUrlString)")

            let authozied = url.startAccessingSecurityScopedResource()
            if authozied {
                let fileCoordinator = NSFileCoordinator()
                fileCoordinator.coordinate(readingItemAt: url, options: [.withoutChanges], error: nil) { (newUrl) in
                    if let fileData = try? Data(contentsOf: newUrl, options: [.mappedIfSafe]) {
                        MKFileManager.writeData(with: fileData, filePath: aimUrlString)
                    }
                    url.stopAccessingSecurityScopedResource()
                    DispatchQueue.main.async {
                        self.completeBlock?(aimUrlString)
                        self.completeBlock = nil
                    }
                }
            }
        }
    }
}

extension DocumentPickerManager: UIDocumentPickerDelegate {

    // 快速重复点击会回调多次
    public func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        if let url = urls.first, lastSelectedUrl == nil {
            lastSelectedUrl = url
            copyFile(url: url)
        }
    }

}
