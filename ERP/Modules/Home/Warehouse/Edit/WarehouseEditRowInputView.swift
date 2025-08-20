//
//  WarehouseEditRowInputView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditRowInputView: UIView {
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "仓库名称")
        return label
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t18
        view.placeholder = "请填写仓库名称"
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

private extension WarehouseEditRowInputView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        addSubview(textField)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        textField.snp.makeConstraints { make in
            make.left.equalTo(92)
            make.right.equalTo(-12)
            make.top.bottom.equalToSuperview()
        }
        mk.setBottomLine(color: .lineae, left: 12)
    }
}
