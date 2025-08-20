//
//  LoginInputItemView.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit

enum LoginInputItemType {
    case phone
    case smsCode
    case password
    case userName
    
    var placeholder: String {
        switch self {
        case .phone:
            return "请输入手机号"
        case .smsCode:
            return "请输入验证码"
        case .password:
            return "请输入密码"
        case .userName:
            return "请输入用户名"
        }
    }
}

class LoginInputItemView: UIView {
    
    var text: String? {
        get {
            return textFiled.text
        }
        set {
            textFiled.text = newValue
        }
    }

    private var itemType: LoginInputItemType
    
    private lazy var textFiled: LimitTextField = {
        let view = LimitTextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.placeholder = itemType.placeholder
        switch itemType {
        case .phone:
            view.keyboardType = .numberPad
            view.clearButtonMode = .always
            view.maxCount = 11
        case .smsCode:
            view.keyboardType = .numberPad
        case .password:
            view.keyboardType = .asciiCapable
            view.isSecureTextEntry = true
        case .userName:
            view.keyboardType = .default
        }
        return view
    }()
    
    init(itemType: LoginInputItemType) {
        self.itemType = itemType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension LoginInputItemView {
    func setupUI() {
        backgroundColor = .white
        layer.borderWidth = 1.0
        layer.borderColor = UIColor.hex(0xF6F6F6).cgColor
        layer.cornerRadius = 8
        addSubview(textFiled)
        textFiled.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(18)
            make.top.bottom.equalToSuperview()
        }
    }
}
