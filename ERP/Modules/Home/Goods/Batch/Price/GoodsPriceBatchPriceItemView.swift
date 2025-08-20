//
//  GoodsPriceBatchPriceItemView.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit
import RxRelay
import IQKeyboardManager

enum GoodsPriceType: String {
    /// 销售价
    case salesPrice
    /// 成本价
    case costPrice
    /// 同行价
    case tradePrice
    /// 专柜价
    case counterPrice
    
    var name: String {
        switch self {
        case .salesPrice:
            return "销售价"
        case .costPrice:
            return "成本价"
        case .tradePrice:
            return "同行价"
        case .counterPrice:
            return "专柜价"
        }
    }
}

class GoodsPriceBatchPriceItemView: UIView {
    
    let editingDidEndRelay = PublishRelay<String>()
    
    private let priceType: GoodsPriceType
    
    private var lastText: String?
    
    var priceText: String? {
        get {
            return textField.text
        }
        set {
            textField.text = newValue
        }
    }
    
    private lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .semibold(15)
        view.textColor = .t00
        view.textAlignment = .center
        view.keyboardType = .numberPad
        view.returnKeyType = .done
        view.delegate = self
        view.keyboardToolbar.doneBarButton.title = "完成"
        return view
    }()
    
    private lazy var typeLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .ta9)
        label.text = priceType.name
        return label
    }()
    
    private lazy var timeLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .td4)
        label.text = "2024.12.03"
        return label
    }()
    
    private lazy var editingTagView: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "goods_price_editing"), for: .normal)
        btn.setTitle("编辑中", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .regular(8)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 2)
        btn.backgroundColor = .theme
        btn.layer.cornerRadius = 1
        btn.isUserInteractionEnabled = false
        btn.isHidden = true
        return btn
    }()
    
    init(priceType: GoodsPriceType) {
        self.priceType = priceType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 2
        layer.borderWidth = 0.5
        layer.borderColor = UIColor.hex(0xD4D4D4).cgColor
        let itemWidth = floor((ScreenHelper.minLength-12*2-12*2 - 8*3)/4.0)
        mk.setConstraintSize(CGSize(width: itemWidth, height: 84))
        
        addSubview(textField)
        addSubview(typeLabel)
        addSubview(timeLabel)
        addSubview(editingTagView)
        textField.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.right.equalToSuperview()
            make.height.equalTo(22)
        }
        typeLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(42)
        }
        timeLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(61)
        }
        editingTagView.snp.makeConstraints { make in
            make.top.equalTo(2)
            make.left.equalTo(2)
            make.size.equalTo(CGSize(width: 38, height: 11))
        }
    }
}


extension GoodsPriceBatchPriceItemView: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        backgroundColor = .hex(0xF5F5F5)
        editingTagView.isHidden = false
        lastText = textField.text
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        backgroundColor = .white
        editingTagView.isHidden = true
        
        guard lastText != textField.text else { return }
        
        editingDidEndRelay.accept(textField.text ?? "")
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return false
    }
 
}
