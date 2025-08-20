//
//  UIScrollViewExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/10.
//

import Foundation

// MARK: - Methods
public extension MKWrapper where Base: UIScrollView {
    
    func scrollToBottom(animated: Bool = true) {
        if base.contentSize.height > base.bounds.height {
            let bottomOffset = CGPoint(x: 0, y: base.contentSize.height - base.bounds.size.height)
            base.setContentOffset(bottomOffset, animated: animated)
        }
    }
    
    func scrollToTop(animated: Bool = true) {
        base.setContentOffset(CGPoint.zero, animated: animated)
    }
    
}
