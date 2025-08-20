//
//  GoodsExportItemCreateTypeView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsExportItemCreateTypeView: GoodsBookCreateTagsView {

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsExportItemCreateTypeView {
    func setupUI() {
        isRequired = true
        titleLabel.text = "出库类型"
    }
}
