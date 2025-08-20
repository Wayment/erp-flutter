//
//  ModifyPasswordViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit

class ModifyPasswordViewController: BaseViewController {
    
    private lazy var secondView: ModifyPasswordView = {
        let view = ModifyPasswordView(stepType: .second)
        view.mk.setTopLine(color: .lineae)
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension ModifyPasswordViewController {
    func setupUI() {
        title = "修改密码"
        view.backgroundColor = .white
        view.addSubview(secondView)
        secondView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: ScreenHelper.navigationBarMaxY, left: 0, bottom: 0, right: 0))
        }
    }

    func setupBind() {
        secondView.confirmModifyPasswordRelay.subscribe(onNext: {[weak self] (oldPassword, newPassword) in
            self?.handleConfirmModify(oldPassword, newPassword: newPassword)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleConfirmModify(_ oldPassword: String, newPassword: String) {
        ToastManager.showLoading()
        APILogin.updatePassword(oldPassword, newPassword: newPassword).subscribe {[weak self] _ in
            ToastManager.showSuccess("修改密码成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
