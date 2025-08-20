//
//  FindPasswordViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/10.
//

import UIKit
import MarkhorKit

class FindPasswordViewController: BaseViewController {
    
    private lazy var contentView: FindPasswordView = {
        let view = FindPasswordView()
        return view
    }()
    
    override func loadView() {
        self.view = contentView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension FindPasswordViewController {
    func setupUI() {
        title = "找回密码"
    }

    func setupBind() {
        contentView.confirmFindRelay.subscribe(onNext: {[weak self] (phone, code, password) in
            self?.handleFind(phone, code: code, password: password)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleFind(_ phone: String, code: String, password: String) {
        ToastManager.showLoading()
        APILogin.retrievePassword(phone, smsCode: code, password: password).subscribe {[weak self] _ in
            ToastManager.showSuccess("找回成功，请重新登录")
            MKMainAsync(after: 2.0) {
                self?.navigationController?.popViewController(animated: true)
            }
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
