//
//  LoginPrivacyView.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit
import CocoaLumberjack

class LoginPrivacyView: UIView {
    
    var isAgree: Bool {
        get {
            return agreeButton.isSelected
        }
        set {
            agreeButton.isSelected = newValue
        }
    }
    
    private lazy var textView: UITextView = {
        let label = UITextView()
        label.backgroundColor = .clear
        label.isEditable = false
        label.isScrollEnabled = false
        label.isSelectable = true
        label.textContainer.lineFragmentPadding = 0
        label.linkTextAttributes = [.foregroundColor: UIColor.theme]
        label.delegate = self
        return label
    }()

    lazy var agreeButton: ThemeSelectButton = {
        let btn = ThemeSelectButton()
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] _ in
            guard let self = self else { return }
            self.agreeButton.isSelected = !self.agreeButton.isSelected
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension LoginPrivacyView {
    func setupUI() {
        addSubview(agreeButton)
        addSubview(textView)
        
        agreeButton.snp.makeConstraints { make in
            make.left.equalToSuperview()
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: 19, height: 19))
        }
        textView.snp.makeConstraints { make in
            make.centerY.equalTo(agreeButton)
            make.left.equalTo(agreeButton.snp.right).offset(4)
        }
        
        // 我已阅读并同意《隐私协议》和《注册协议》privacy
        let attributedString = NSMutableAttributedString()
        let proAttribute1 = NSAttributedString(string: "我已阅读并同意",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.tcc])
        let proAttribute2 = NSAttributedString(string: "《用户协议》",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.theme, .link: "protocol://"])
        let proAttribute3 = NSAttributedString(string: "与",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.tcc])
        let proAttribute4 = NSAttributedString(string: "《隐私协议》",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.theme, .link: "privacy://"])
        attributedString.append(proAttribute1)
        attributedString.append(proAttribute2)
        attributedString.append(proAttribute3)
        attributedString.append(proAttribute4)
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 8
        paragraphStyle.lineBreakMode = .byWordWrapping
        paragraphStyle.alignment = .center
        attributedString.addAttributes([.paragraphStyle: paragraphStyle], range: NSRange(location: 0, length: attributedString.length))
        textView.attributedText = attributedString
    }
}

extension LoginPrivacyView: UITextViewDelegate {
    func textView(_ textView: UITextView, shouldInteractWith URL: URL, in characterRange: NSRange, interaction: UITextItemInteraction) -> Bool {
        if URL.scheme == "protocol" {
            DDLogDebug("跳转 用户协议")
            SceneManager.userAgreementPage()
            return false
        } else if URL.scheme == "privacy" {
            DDLogDebug("跳转 隐私协议")
            SceneManager.userPrivacyPage()
            return false
        }
        return true
    }
}
