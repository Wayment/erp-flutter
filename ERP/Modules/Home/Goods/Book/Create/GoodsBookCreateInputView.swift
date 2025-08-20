//
//  GoodsBookCreateInputView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateInputView: GoodsBookCreateBaseItemView {
    
    lazy var textField: LimitTextField = {
        let view = LimitTextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.textAlignment = .right
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsBookCreateInputView {
    func setupUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        addSubview(textField)
        textField.snp.makeConstraints { make in
            make.left.equalTo(92)
            make.right.equalTo(-16)
            make.top.bottom.equalToSuperview()
        }
    }
}
