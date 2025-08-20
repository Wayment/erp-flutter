//
//  GoodsListFullFilterInputViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit

class GoodsListFullFilterInputViewCell: GoodsListFullFilterBaseViewCell {
    
    var textValue: String? {
        get {
            if let text = textField.text, !text.isEmpty {
                return text
            }
            return nil
        }
        set {
            textField.text = newValue
        }
    }
    
    private lazy var inputBackView: UIView = {
        let view = UIView()
        view.backgroundColor = .tf9
        view.layer.cornerRadius = 4
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.tcc.cgColor
        return view
    }()
    
    private lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(12)
        view.textColor = .t11
        view.clearButtonMode = .always
        return view
    }()

    override init(filterType: GoodsListFullFilterType) {
        super.init(filterType: filterType)
        setupUI()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func clearSelected() {
        super.clearSelected()
        textField.text = nil
    }

}

private extension GoodsListFullFilterInputViewCell {
    
    func setupUI() {
        mk.setConstraintSize(CGSize(width: 300, height: 78))
        
        addSubview(inputBackView)
        inputBackView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(26)
        }
        inputBackView.addSubview(textField)
        textField.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 14, bottom: 0, right: 0))
        }
        
        switch filterType {
        case .consumerName:
            textField.placeholder = "请输入客户名字"
        case .consumerPhone:
            textField.placeholder = "请输入客户手机号"
            textField.keyboardType = .numberPad
        default:
            break
        }
    }
}
