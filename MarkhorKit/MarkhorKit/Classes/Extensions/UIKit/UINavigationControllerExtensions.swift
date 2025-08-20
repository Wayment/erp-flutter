//
//  UINavigationExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/28.
//

import Foundation

public extension MKWrapper where Base: UINavigationController {
    
    func previousViewController() -> UIViewController? {
        let count = base.viewControllers.count
        let previousCount = count - 2
        if previousCount > 0 {
            return base.viewControllers[previousCount]
        }
        return nil
    }
    
}
