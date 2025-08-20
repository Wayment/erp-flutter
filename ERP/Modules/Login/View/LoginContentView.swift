//
//  LoginContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit
import RxRelay

class LoginContentView: UIView {
    
    let smsLoginRelay = PublishRelay<(String, String)>()
    let passwordLoginRelay = PublishRelay<(String, String)>()
    let findPasswordRelay = PublishRelay<Void>()

    private lazy var bgView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "login_bg"))
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(28), textColor: .t11, text: "登录")
        if AppDebugger.shared.isDev {
            label.mk.addTapGesture { _ in
                ERPAPIConfig.showServerPicker()
            }
        }
        return label
    }()
    private lazy var advertLabel: UILabel = {
        let label = UILabel(font: .regular(16), textColor: .t9c, text: "一体化·数字化 二奢ERP解决方案")
        return label
    }()
    
    private lazy var phoneItemView: LoginInputItemView = {
        let view = LoginInputItemView(itemType: .phone)
        return view
    }()
    private lazy var smsCodeItemView: LoginInputItemView = {
        let view = LoginInputItemView(itemType: .smsCode)
        return view
    }()
    private lazy var askButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("获取验证码", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.askSms()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var usernameItemView: LoginInputItemView = {
        let view = LoginInputItemView(itemType: .userName)
        view.isHidden = true
        if AppDebugger.shared.isDebug {
            view.text = "梁慧明"
        }
        return view
    }()
    private lazy var passwordItemView: LoginInputItemView = {
        let view = LoginInputItemView(itemType: .password)
        view.isHidden = true
        if AppDebugger.shared.isDebug {
            view.text = "123456"
        }
        return view
    }()
    
    private lazy var switchButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("密码登录", for: .normal)
        btn.setTitle("验证码登录", for: .selected)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -12, left: -12, bottom: -12, right: -12)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.switchButton.isSelected = !self.switchButton.isSelected
            self.handleSwitchPassword(self.switchButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var forgetButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("忘记密码", for: .normal)
        btn.setTitleColor(.tcc, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -12, left: -12, bottom: -12, right: -12)
        btn.rx.tap.bind(to: findPasswordRelay).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()

    private lazy var confirmButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("登录", for: .normal)
        btn.setTitleColor(.white, for: .normal)
        btn.titleLabel?.font = .medium(16)
        btn.setBackgroundImage(UIImage(named: "login_confirm_btn_bg"), for: .normal)
        btn.setBackgroundImage(UIImage(named: "login_confirm_btn_bg"), for: .highlighted)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var privacyView: LoginPrivacyView = {
        let view = LoginPrivacyView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        switchButton.isSelected = true
        handleSwitchPassword(switchButton.isSelected)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension LoginContentView {
    func setupUI() {
        addSubview(bgView)
        addSubview(titleLabel)
        addSubview(advertLabel)
        addSubview(phoneItemView)
        addSubview(smsCodeItemView)
        addSubview(askButton)
        addSubview(usernameItemView)
        addSubview(passwordItemView)
        addSubview(switchButton)
        addSubview(forgetButton)
        addSubview(confirmButton)
        addSubview(privacyView)
        bgView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(387.scale)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+34)
            make.left.equalTo(20)
        }
        advertLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(12)
            make.left.equalTo(20)
        }
        phoneItemView.snp.makeConstraints { make in
            make.top.equalTo(advertLabel.snp.bottom).offset(22)
            make.left.right.equalToSuperview().inset(15)
            make.height.equalTo(50)
        }
        smsCodeItemView.snp.makeConstraints { make in
            make.top.equalTo(advertLabel.snp.bottom).offset(84)
            make.left.equalToSuperview().inset(16)
            make.right.equalTo(-158)
            make.height.equalTo(50)
        }
        askButton.snp.makeConstraints { make in
            make.top.equalTo(smsCodeItemView.snp.top)
            make.left.equalTo(smsCodeItemView.snp.right).offset(16)
            make.height.equalTo(50)
            make.right.equalTo(-16)
        }
        usernameItemView.snp.makeConstraints { make in
            make.top.equalTo(advertLabel.snp.bottom).offset(22)
            make.left.right.equalToSuperview().inset(15)
            make.height.equalTo(50)
        }
        passwordItemView.snp.makeConstraints { make in
            make.top.equalTo(advertLabel.snp.bottom).offset(84)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(50)
        }
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(advertLabel.snp.bottom).offset(162)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        switchButton.snp.makeConstraints { make in
            make.top.equalTo(confirmButton.snp.bottom).offset(24)
            make.left.equalTo(16)
        }
        forgetButton.snp.makeConstraints { make in
            make.top.equalTo(confirmButton.snp.bottom).offset(24)
            make.right.equalTo(-16)
        }
        privacyView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin-12)
            make.height.equalTo(20)
            make.width.equalTo(312)
        }
    }
    
    func handleSwitchPassword(_ isPassword: Bool) {
        if isPassword {
            passwordItemView.isHidden = false
            usernameItemView.isHidden = false
            smsCodeItemView.isHidden = true
            askButton.isHidden = true
            forgetButton.isHidden = false
        } else {
            passwordItemView.isHidden = true
            usernameItemView.isHidden = true
            smsCodeItemView.isHidden = false
            askButton.isHidden = false
            forgetButton.isHidden = true
        }
    }
    
    func askSms() {
        guard let phone = phoneItemView.text, phone.isPhoneValid() else {
            ToastManager.showText(LoginInputItemType.phone.placeholder)
            return
        }
        ToastManager.showLoading()
        APILogin.smsSendLogin(phone).subscribe {[weak self] _ in
            ToastManager.showText("获取验证码成功")
            self?.setSmsEnable(false)
            self?.startCountdown(second: 10)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func setSmsEnable(_ isEnable: Bool) {
        if isEnable {
            askButton.layer.borderColor = UIColor.theme.cgColor
            askButton.setTitleColor(.theme, for: .normal)
            askButton.isUserInteractionEnabled = true
            askButton.setTitle("获取验证码", for: .normal)
        } else {
            askButton.layer.borderColor = UIColor.td4.cgColor
            askButton.setTitleColor(.td4, for: .normal)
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
        guard privacyView.isAgree else {
            let alertVC = LoginAlertViewController()
            alertVC.confirmBlock = {[weak self] in
                self?.privacyView.isAgree = true
                self?.doLogin()
            }
            alertVC.customShow(direction: .center)
            return
        }
        doLogin()
    }
    
    func doLogin() {
        let isPasswordMode = switchButton.isSelected

        if isPasswordMode {
            guard let name = usernameItemView.text, name.count > 0 else {
                ToastManager.showText(LoginInputItemType.userName.placeholder)
                return
            }
            guard let password = passwordItemView.text, password.count > 0 else {
                ToastManager.showText(LoginInputItemType.password.placeholder)
                return
            }
            passwordLoginRelay.accept((name, password))
        } else {
            guard let phone = phoneItemView.text, phone.isPhoneValid() else {
                ToastManager.showText(LoginInputItemType.phone.placeholder)
                return
            }
            guard let code = smsCodeItemView.text, code.count > 0 else {
                ToastManager.showText(LoginInputItemType.smsCode.placeholder)
                return
            }
            smsLoginRelay.accept((phone, code))
        }
    }
}
