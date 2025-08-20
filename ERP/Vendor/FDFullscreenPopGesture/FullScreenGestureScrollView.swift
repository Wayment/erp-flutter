//
//  FullScreenGestureScrollView.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/6/4.
//

import UIKit

public class FullScreenGestureScrollView: UIScrollView, UIGestureRecognizerDelegate {

    public func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        guard contentOffset.x <= 0 else { return false }
        if let delegate = otherGestureRecognizer.delegate,
           let fullClass = NSClassFromString("_FDFullscreenPopGestureRecognizerDelegate"),
           delegate.isKind(of: fullClass) {
            return true
        }
        return false
    }
    
}

