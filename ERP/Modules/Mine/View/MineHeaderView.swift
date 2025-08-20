//
//  MineHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit

class MineHeaderView: UIView {
    
    private lazy var avatarView: AvatarView = {
        let view = AvatarView(cornerRadius: 24)
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t11)
        return label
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
        titleLabel.text = UserManager.shared.userInfo?.user.nickName
    }
}

private extension MineHeaderView {
    func setupUI() {
        addSubview(avatarView)
        addSubview(titleLabel)
        avatarView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.equalTo(22)
            make.width.height.equalTo(48)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalTo(avatarView)
            make.left.equalTo(avatarView.snp.right).offset(12)
        }
    }
}
