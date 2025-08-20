//
//  DataExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/6/12.
//

import Foundation

public extension Data {
    
    func string(encoding: String.Encoding) -> String? {
        return String(data: self, encoding: encoding)
    }
    
    var hexString: String {
        return reduce("") {
           return $0 + String(format: "%02x", $1)
        }
    }
}
