//
//  GoodsBookCreatePriceView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreatePriceView: GoodsBookCreateBaseItemView {
    
    private lazy var unitLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11, text: "元")
        return label
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.textAlignment = .right
        view.keyboardType = .numberPad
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

private extension GoodsBookCreatePriceView {
    func setupUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        addSubview(unitLabel)
        addSubview(textField)
        unitLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
        textField.snp.makeConstraints { make in
            make.right.equalTo(unitLabel.snp.left).offset(-6)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(200)
        }
    }
}
