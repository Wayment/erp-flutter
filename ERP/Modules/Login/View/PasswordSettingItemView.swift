//
//  PasswordSettingItemView.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit

enum PasswordSettingItemType {
    case originPassword
    case newPassword
    case confirmPassword
    case phone
    case smsCode
    
    var placeholder: String {
        switch self {
        case .originPassword:
            return "请输入原始密码"
        case .newPassword:
            return "请输入6-16位新密码"
        case .confirmPassword:
            return "请再次确认新密码"
        case .phone:
            return "请填写找回手机号"
        case .smsCode:
            return "验证码"
        }
    }
}

class PasswordSettingItemView: UIView {
    
    var text: String? {
        return textFiled.text
    }

    var itemType: PasswordSettingItemType
    
    private lazy var textFiled: LimitTextField = {
        let view = LimitTextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.placeholder = itemType.placeholder
        switch itemType {
        case .originPassword, .newPassword, .confirmPassword:
            view.keyboardType = .asciiCapable
            view.isSecureTextEntry = true
        case .phone:
            view.keyboardType = .numberPad
            view.clearButtonMode = .always
            view.maxCount = 11
        case .smsCode:
            view.keyboardType = .numberPad
        }
        return view
    }()
    
    init(itemType: PasswordSettingItemType) {
        self.itemType = itemType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension PasswordSettingItemView {
    func setupUI() {
        backgroundColor = .white
        addSubview(textFiled)
        textFiled.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(12)
            make.top.bottom.equalToSuperview()
        }
        mk.setBottomLine(color: .hex(0xF5F5F5), left: 12)
    }
}
