//
//  UIControlExtensions.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/15.
//

import Foundation

private struct ControlAssociatedKeys {
    static var hitInsetsKey = 0
}

public extension MKWrapper where Base: UIControl {

    /// 增加响应区域
    var hitTestEdgeInsets: UIEdgeInsets {
        set {
            objc_setAssociatedObject(base, &ControlAssociatedKeys.hitInsetsKey, newValue, objc_AssociationPolicy.OBJC_ASSOCIATION_COPY)
        }
        get {
            if let insets = objc_getAssociatedObject(base, &ControlAssociatedKeys.hitInsetsKey) as? UIEdgeInsets {
                return insets
            }
            return .zero
        }
    }
    
}

extension UIControl {
    override open func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        if mk.hitTestEdgeInsets == .zero || isHidden || !isEnabled || !isUserInteractionEnabled {
            return super.point(inside: point, with: event)
        }
        let hitFrame = bounds.inset(by: mk.hitTestEdgeInsets)
        return hitFrame.contains(point)
    }
}
