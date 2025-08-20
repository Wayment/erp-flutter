//
//  GoodsPriceInputView.swift
//  ERP
//
//  Created by wyman on 2025/4/7.
//

import UIKit
import MarkhorKit
import IQKeyboardManager

class GoodsPriceInputView: UIView {
    
    var changePriceBlock: ((_ price: Double) -> ())?
    
    lazy var headerLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t18, text: "¥")
        return label
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .medium(14)
        view.textColor = .t18
        view.keyboardType = .numberPad
        view.delegate = self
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

private extension GoodsPriceInputView {
    func setupUI() {
        layer.cornerRadius = 4
        layer.borderWidth = 0.5
        layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        backgroundColor = .hex(0xF5F5F5)
        
        addSubview(headerLabel)
        addSubview(textField)
        
        headerLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(8)
        }
        textField.snp.makeConstraints { make in
            make.left.equalTo(18)
            make.top.bottom.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}

extension GoodsPriceInputView: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        let price = textField.text?.doubleValue ?? 0
        changePriceBlock?(price)
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return false
    }

}
