//
//  GoodsBookDetailContentView.swift
//  ERP
//
//  Created by wyman on 2025/4/1.
//

import UIKit
import MarkhorKit

class GoodsBookDetailContentView: GoodsBookCreateContentView {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        stackView.isUserInteractionEnabled = false
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}
