//
//  LoginViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

class LoginViewController: BaseViewController {
    
    private lazy var loginView: LoginContentView = {
        let view = LoginContentView()
        return view
    }()
    
    override func loadView() {
        self.view = loginView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension LoginViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.backgroundColor = .white
    }

    func setupBind() {
        loginView.findPasswordRelay.subscribe(onNext: {[weak self] in
            self?.handleFindPassword()
        }).disposed(by: rx.disposeBag)
        
        loginView.smsLoginRelay.subscribe(onNext: {[weak self] (phone, code) in
            self?.handleSmsLogin(phone, code: code)
        }).disposed(by: rx.disposeBag)
        
        loginView.passwordLoginRelay.subscribe(onNext: {[weak self] (name, password) in
            self?.handlePasswordLogin(name, password: password)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleFindPassword() {
        let vc = FindPasswordViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleSmsLogin(_ phone: String, code: String) {
        ToastManager.showLoading()
        APILogin.smsLogin(phone, smsCode: code).subscribe { model in
            ToastManager.hideLoading()
            LoginHelper.handleLoginSuccess(model: model)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handlePasswordLogin(_ name: String, password: String) {
        ToastManager.showLoading()
        APILogin.passwordLogin(username: name, passsword: password).subscribe { model in
            ToastManager.hideLoading()
            LoginHelper.handleLoginSuccess(model: model)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
