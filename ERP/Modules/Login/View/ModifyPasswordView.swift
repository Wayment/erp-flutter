//
//  ModifyPasswordView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

enum ModifyPasswordStepType {
    case first
    case second
}

class ModifyPasswordView: UIView {
    
    let confirmOriginPasswordRelay = PublishRelay<String>()
    let confirmModifyPasswordRelay = PublishRelay<(String,String)>()

    private var stepType: ModifyPasswordStepType
    
     lazy var originItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .originPassword)
        return view
    }()
    
    private lazy var newItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .newPassword)
        return view
    }()
    
    private lazy var confirmItemView: PasswordSettingItemView = {
        let view = PasswordSettingItemView(itemType: .confirmPassword)
        return view
    }()
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton()
        btn.setTitle("立即找回", for: .normal)
        return btn
    }()

    init(stepType: ModifyPasswordStepType) {
        self.stepType = stepType
        super.init(frame: .zero)
        backgroundColor = .mainBackground
        if stepType == .first {
            setupFistStepUI()
        } else {
            setupSecondStepUI()
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

private extension ModifyPasswordView {
    
    func setupFistStepUI() {
        addSubview(originItemView)
        addSubview(confirmButton)
        
        originItemView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+136)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        
        confirmButton.setTitle("下一步", for: .normal)
        confirmButton.rx.tap.subscribe(onNext: {[weak self] _ in
            self?.handleOriginConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func setupSecondStepUI() {
        backgroundColor = .mainBackground
        addSubview(originItemView)
        addSubview(newItemView)
        addSubview(confirmItemView)
        addSubview(confirmButton)

        originItemView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        newItemView.snp.makeConstraints { make in
            make.top.equalTo(originItemView.snp.bottom).offset(20)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        confirmItemView.snp.makeConstraints { make in
            make.top.equalTo(newItemView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(52)
        }
        
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(confirmItemView.snp.bottom).offset(64)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        
        confirmButton.setTitle("立即修改", for: .normal)
        confirmButton.rx.tap.subscribe(onNext: {[weak self] _ in
            self?.handleNewConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleOriginConfirm() {
        guard let oldPassword = originItemView.text, oldPassword.count >= 6 else {
            ToastManager.showText("请输入原始密码")
            return
        }
        confirmOriginPasswordRelay.accept(oldPassword)
    }
    
    func handleNewConfirm() {
        
        guard let oldPassword = originItemView.text, oldPassword.count >= 6 else {
            ToastManager.showText("请输入原始密码")
            return
        }
        
        guard let firstPassword = newItemView.text, firstPassword.count >= 6 else {
            ToastManager.showText(newItemView.itemType.placeholder)
            return
        }
        guard let secondPassword = confirmItemView.text, secondPassword.count >= 6 else {
            ToastManager.showText(confirmItemView.itemType.placeholder)
            return
        }
        guard firstPassword == secondPassword else {
            ToastManager.showText("请输入一致的密码")
            return
        }
        
        confirmModifyPasswordRelay.accept((oldPassword, secondPassword))
    }
    
}
