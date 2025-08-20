//
//  FindPasswordView.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit
import RxRelay

class FindPasswordView: UIView {
    
    let confirmFindRelay = PublishRelay<(String, String, String)>()
    
    private lazy var phoneItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .phone)
        return view
    }()
    
    private lazy var codeItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .smsCode)
        return view
    }()
    
    private lazy var passwordItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .newPassword)
        return view
    }()
    
    private lazy var askButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("获取验证码", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.askSms()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton()
        btn.setTitle("立即找回", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleConfirm()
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

private extension FindPasswordView {
    func setupUI() {
        backgroundColor = .mainBackground
        addSubview(phoneItemView)
        addSubview(codeItemView)
        addSubview(passwordItemView)

        addSubview(confirmButton)
        phoneItemView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        codeItemView.snp.makeConstraints { make in
            make.top.equalTo(phoneItemView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        passwordItemView.snp.makeConstraints { make in
            make.top.equalTo(codeItemView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+136+52)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        
        codeItemView.addSubview(askButton)
        askButton.snp.makeConstraints { make in
            make.top.right.bottom.equalToSuperview()
            make.width.equalTo(102)
        }
    }
    
    func askSms() {
        guard let phone = phoneItemView.text, phone.isPhoneValid() else {
            ToastManager.showText(LoginInputItemType.phone.placeholder)
            return
        }
        
        ToastManager.showLoading()
        APILogin.smsSendForgottenPwd(phone).subscribe {[weak self] _ in
            ToastManager.showText("获取验证码成功")
            self?.setSmsEnable(false)
            self?.startCountdown(second: 60)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
        
    }
    
    func setSmsEnable(_ isEnable: Bool) {
        if isEnable {
            askButton.setTitleColor(.theme, for: .normal)
            askButton.isUserInteractionEnabled = true
            askButton.setTitle("获取验证码", for: .normal)
        } else {
            askButton.setTitleColor(.tcc, for: .normal)
            askButton.isUserInteractionEnabled = false
        }
    }
    
    func startCountdown(second: Int) {
        var countSec: Int = second
        askButton.setTitle("\(countSec)s", for: .normal)
        let cdTimer = Timer(timeInterval: 1, repeats: true, block: {[weak self] timer in
            countSec -= 1
            self?.askButton.setTitle("\(countSec)s", for: .normal)
            if countSec <= 0 {
                timer.invalidate()
                self?.setSmsEnable(true)
            }
        })
        RunLoop.main.add(cdTimer, forMode: .common)
    }
    
    
    func handleConfirm() {
        guard let phone = phoneItemView.text, phone.isPhoneValid() else {
            ToastManager.showText(PasswordSettingItemType.phone.placeholder)
            return
        }
        guard let code = codeItemView.text, code.count > 0 else {
            ToastManager.showText(PasswordSettingItemType.smsCode.placeholder)
            return
        }
        guard let password = passwordItemView.text, password.count >= 6  else {
            ToastManager.showText(PasswordSettingItemType.newPassword.placeholder)
            return
        }
        confirmFindRelay.accept((phone, code, password))
    }
}
