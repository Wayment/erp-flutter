//
//  AssetHelper.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/31.
//

import Foundation

public extension MKWrapper where Base: UIImage {
    
    static func bundle(named: String) -> UIImage? {
        return UIImage(named: named, in: Bundle.MarkhorBundle, compatibleWith: nil)
    }
    
}

extension Bundle {
    
    private class _BundleClass { }
    
    static let MarkhorBundle: Bundle = {
        let bundle = Bundle(for: _BundleClass.self)
        guard let url = bundle.url(forResource: "MarkhorKit", withExtension: "bundle"),
                let resource = Bundle(url: url) else {
            return bundle
        }
        return resource
    }()
    
}

