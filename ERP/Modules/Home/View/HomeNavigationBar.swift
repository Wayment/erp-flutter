//
//  HomeNavigationBar.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class HomeNavigationBar: UIView {
    
    let qrcodeScanRley = PublishRelay<Void>()
    
    private lazy var contentView: UIView = {
        let view = UIView()
        return view
    }()
    
    private lazy var avatarView: AvatarView = {
        let view = AvatarView(cornerRadius: 21)
        view.mk.addTapGesture { _ in
            SceneManager.tabbarHomeType(.mine)
        }
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .bold(20), textColor: .white)
        return label
    }()
    
    private lazy var welcomeLable: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .white)
        label.text = "欢迎使用睐回云仓管理系统"
        return label
    }()
    
    private lazy var qrButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "home_navigation_qr"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.bind(to: qrcodeScanRley).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func updateUserInfo() {
        avatarView.url = UserManager.shared.userInfo?.user.avatar
        let nickName = UserManager.shared.userInfo?.user.nickName ?? ""
        titleLabel.text = "Hello,\(nickName)"
    }

}

private extension HomeNavigationBar {
    func setupUI() {
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarHeight)
        }
        
        contentView.addSubview(avatarView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(welcomeLable)
        contentView.addSubview(qrButton)
        
        avatarView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
            make.width.height.equalTo(42)
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.left.equalTo(avatarView.snp.right).offset(8)
        }
        welcomeLable.snp.makeConstraints { make in
            make.top.equalTo(28)
            make.left.equalTo(avatarView.snp.right).offset(8)
        }
        qrButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
            make.width.height.equalTo(32)
        }
    }
    
}
