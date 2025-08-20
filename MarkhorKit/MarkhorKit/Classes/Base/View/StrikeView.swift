//
//  StrikeView.swift
//  VillageModule
//
//  Created by Wyman on 2024/6/6.
//

import UIKit

open class StrikeView: UIView {

    open override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        let hitView = super.hitTest(point, with: event)
        if let hitView = hitView,  hitView.isEqual(self) {
            return nil
        }
        return hitView
    }

}
