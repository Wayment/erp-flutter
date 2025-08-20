//
//  StaffLeftViewCell.swift
//  ERP
//
//  Created by wyman on 2025/8/2.
//

import UIKit
import MarkhorKit


class StaffLeftViewCell: UITableViewCell, Reusable {

    var model: UserInfoModel? {
        didSet {
            guard let model = model else { return }
            avatarView.url = model.avatar
            nameLabel.text = nil
            roleLabel.text = nil
            jobLabel.text = nil
            if !model.nickName.isEmpty {
                nameLabel.text = "姓名：\(model.nickName)"
            }
            if !model.roleNames.isEmpty {
                roleLabel.text = "角色：\(model.roleNames)"
            }
            if !model.postNames.isEmpty {
                jobLabel.text = "身份：\(model.postNames)"
            }
        }
    }
    
    private lazy var avatarView: AvatarView = {
        let view = AvatarView(cornerRadius: 9)
        return view
    }()
    

    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var roleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var jobLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        label.numberOfLines = 0
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension StaffLeftViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(avatarView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(roleLabel)
        contentView.addSubview(jobLabel)
        
        avatarView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(24)
            make.width.height.equalTo(18)
        }

        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(42+8)
            make.right.equalTo(-16)
        }
        roleLabel.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(6)
            make.left.equalTo(nameLabel.snp.left)
            make.right.equalTo(-16)
        }
        jobLabel.snp.makeConstraints { make in
            make.top.equalTo(roleLabel.snp.bottom).offset(6)
            make.left.equalTo(nameLabel.snp.left)
            make.right.equalTo(-16)
            make.bottom.equalTo(-12)
        }

        contentView.mk.setBottomLine(color: .lineae, left: 8)
    }
}
