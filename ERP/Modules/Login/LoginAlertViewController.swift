//
//  LoginAlertViewController.swift
//  ERP
//
//  Created by wyman on 2025/8/1.
//

import UIKit
import MarkhorKit

class LoginAlertViewController: SheetViewController {
    
    var confirmBlock: (() -> ())?
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(frame: CGRect.zero)
        label.font = UIFont.medium(22)
        label.textColor = UIColor.hex(0x181818)
        label.text = "欢迎使用睐回ERP"
        return label
    }()
    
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
    
    private lazy var cancleButton: ThemeGrayFillButton = {
        let btn = ThemeGrayFillButton(type: .custom)
        btn.setTitle("不同意", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("同意并登录", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.confirmBlock?()
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

}

private extension LoginAlertViewController {
    func setupUI() {
        contentView.layer.cornerRadius = 8
        contentView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength - 64)
        }
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(textView)

        let textInset: CGFloat = 16
        titleLabel.snp.makeConstraints { (make) in
            make.top.equalTo(24)
            make.left.right.equalToSuperview().inset(textInset)
        }
        
        // 我已阅读并同意《隐私协议》和《注册协议》privacy
        let attributedString = NSMutableAttributedString()
        let proAttribute1 = NSAttributedString(string: "为保障与你相关的合法权益，请阅读并容易\n",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.t11])
        let proAttribute2 = NSAttributedString(string: "《用户协议》",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.theme, .link: "protocol://"])
        let proAttribute3 = NSAttributedString(string: "与",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.t11])
        let proAttribute4 = NSAttributedString(string: "《隐私协议》",
                                               attributes: [.font: UIFont.regular(14), .foregroundColor: UIColor.theme, .link: "privacy://"])
        attributedString.append(proAttribute1)
        attributedString.append(proAttribute2)
        attributedString.append(proAttribute3)
        attributedString.append(proAttribute4)
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 8
        paragraphStyle.lineBreakMode = .byWordWrapping
        attributedString.addAttributes([.paragraphStyle: paragraphStyle], range: NSRange(location: 0, length: attributedString.length))
        textView.attributedText = attributedString
            
        textView.snp.makeConstraints { (make) in
            make.top.equalTo(titleLabel.snp.bottom).offset(24)
            make.left.right.equalToSuperview().inset(textInset)
            make.height.equalTo(48)
        }
        
        let stackView = UIStackView.HFillStack(spacing: 12)
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(textView.snp.bottom).offset(36)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(42)
            make.bottom.equalTo(-20)
        }
        stackView.addArrangedSubview(cancleButton)
        stackView.addArrangedSubview(confirmButton)
 
    }


}


extension LoginAlertViewController: UITextViewDelegate {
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
