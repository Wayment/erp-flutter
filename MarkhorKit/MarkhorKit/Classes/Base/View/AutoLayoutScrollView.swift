//
//  AutoLayoutScrollView.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/30.
//

import UIKit

open class AutoLayoutScrollView: UIScrollView {
    
    public lazy var containView: UIView = {
         let containView = UIView()
         return containView
     }()

    public override init(frame: CGRect) {
        super.init(frame: frame)
        baseSetupUI()
    }
    
    required public init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func baseSetupUI() {
        addSubview(containView)
        containView.frame = bounds
    }
    
    public func customLayoutScrollView() {
        let containHeight = containView.systemLayoutSizeFitting(UIView.layoutFittingCompressedSize).height
        containView.frame = CGRect(x: 0, y: 0, width: frame.width, height: containHeight)
        contentSize = containView.frame.size
        superview?.layoutIfNeeded()
    }
    
}
