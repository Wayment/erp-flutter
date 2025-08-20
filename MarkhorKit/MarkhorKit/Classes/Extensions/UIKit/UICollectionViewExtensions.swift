//
//  UICollectionViewExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/11/23.
//

import Foundation
import UIKit

/// method
public extension MKWrapper where Base: UICollectionView {
    
    var fullWidth: CGFloat {
        return base.frame.width - base.contentInset.left - base.contentInset.right
    }
}
