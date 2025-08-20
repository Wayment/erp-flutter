//
//  BundleExtensins.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/15.
//

import Foundation

/**
 获取相关信息
 eg. Bundle.main.releaseVersionNumber
 */
public extension Bundle {
    /// 获取版本号
    var releaseVersion: String {
        return infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    /// 获取build号
    var buildVersionNumber: String {
        return infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    var bundleId: String {
        return infoDictionary?["CFBundleIdentifier"] as? String ?? "error"
    }
    
    var displayName: String {
        return infoDictionary?["CFBundleDisplayName"] as? String ?? ""
    }

}
