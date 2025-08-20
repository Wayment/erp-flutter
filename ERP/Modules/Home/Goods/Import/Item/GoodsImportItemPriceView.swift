//
//  GoodsImportItemPriceView.swift
//  ERP
//
//  Created by wyman on 2025/1/20.
//

import UIKit
import MarkhorKit

class GoodsImportItemPriceView: GoodsImportItemBaseView {
    
    var dollorValue: String? {
        get {
            if let text = textField.text, !text.isEmpty {
                return text
            }
            return nil
        }
        set {
            if let value = newValue, value == "-" {
                textField.text = nil
            } else {
                textField.text = newValue
            }
        }
    }
    
    var placeholder: String? {
        didSet {
            textField.placeholder = placeholder
        }
    }
    
    lazy var unitLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "元")
        return label
    }()
    
    private lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t18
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

private extension GoodsImportItemPriceView {
    func setupUI() {
        addSubview(unitLabel)
        addSubview(textField)
        unitLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
        textField.snp.makeConstraints { make in
            make.right.equalTo(-36)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength*0.6)
        }
    }
}
