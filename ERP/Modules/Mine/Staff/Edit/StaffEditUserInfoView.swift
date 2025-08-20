//
//  StaffEditUserInfoView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffEditUserInfoView: UIView {
    
    var avatarUrl: String? {
        didSet {
            avatarView.url = avatarUrl
        }
    }
    
    var nickName: String? {
        get {
            return nameItemView.textField.text
        }
        set {
            nameItemView.textField.text = newValue
        }
    }
    
    var phone: String? {
        get {
            return phoneItemView.textField.text
        }
        set {
            phoneItemView.textField.text = newValue
        }
    }
    
    var userName: String? {
        get {
            return userIdItemView.textField.text
        }
        set {
            userIdItemView.textField.text = newValue
        }
    }
    
    var originInfo: UserInfoModel? {
        didSet {
            guard let info = originInfo else { return }
            avatarUrl = info.avatar
            nickName = info.nickName
            phone = info.phonenumber
            userName = info.userName
        }
    }
    
    private lazy var avatarView: AvatarView = {
        let view = AvatarView(cornerRadius: 31)
        view.mk.addTapGesture {[weak self] _ in
            self?.selectImage()
        }
        return view
    }()
    
    private lazy var editIcon: UIImageView = {
        let view = UIImageView(image: UIImage(named: "staff_info_edit"))
        return view
    }()
    
    lazy var nameItemView: StaffRowInputView = {
        let view = StaffRowInputView()
        view.titleLabel.text = "员工姓名"
        view.textField.placeholder = "请填写员工姓名"
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        return view
    }()
    
    lazy var phoneItemView: StaffRowInputView = {
        let view = StaffRowInputView()
        view.titleLabel.text = "手机号"
        view.textField.placeholder = "请填写手机号"
        view.textField.keyboardType = .numberPad
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        return view
    }()
    
    lazy var userIdItemView: StaffRowInputView = {
        let view = StaffRowInputView()
        view.titleLabel.text = "用户名"
        view.textField.placeholder = "请填写用户名"
//        view.textField.isUserInteractionEnabled = false
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        view.backgroundColor = .white
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StaffEditUserInfoView {
    func setupUI() {
        snp.makeConstraints { make in
            make.size.equalTo(CGSize(width: ScreenHelper.minLength, height: 264))
        }
        
        addSubview(avatarView)
        addSubview(editIcon)
        addSubview(stackView)
        avatarView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(16)
            make.size.equalTo(CGSize(width: 62, height: 62))
        }
        stackView.snp.makeConstraints { make in
            make.bottom.equalTo(-10)
            make.left.right.equalToSuperview()
            make.height.equalTo(52*3)
        }
        editIcon.snp.makeConstraints { make in
            make.bottom.equalTo(avatarView.snp.bottom)
            make.right.equalTo(avatarView.snp.right)
        }
        
        stackView.addArrangedSubview(nameItemView)
        stackView.addArrangedSubview(phoneItemView)
        stackView.addArrangedSubview(userIdItemView)
    }
    
    func selectImage() {
        PhotoPickerManager.shared.openPicker(maxCount: 1, isEditAfterSelect: true) { images in
            guard let selectedImage = images.first else { return }
            APIUploader.imageUpload(selectedImage).subscribe {[weak self] url in
                self?.avatarUrl = url
            } onFailure: { err in
                ToastManager.showError(err.toastText)
            }.disposed(by: self.rx.disposeBag)
        }
    }
}
