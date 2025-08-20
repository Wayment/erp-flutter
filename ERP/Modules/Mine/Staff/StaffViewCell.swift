//
//  StaffViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit


class StaffViewCell: UITableViewCell, Reusable {

    var model: UserInfoModel? {
        didSet {
            guard let model = model else { return }
            avatarView.url = model.avatar
            nameLabel.text = model.nickName
            roleLabel.text = model.roleNames
            jobLabel.text = model.postNames
        }
    }
    
    private lazy var avatarView: AvatarView = {
        let view = AvatarView(cornerRadius: 9)
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 2)
        return view
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var roleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var jobLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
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

private extension StaffViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.left.equalTo(28)
            make.right.equalTo(-12)
            make.centerY.equalToSuperview()
            make.height.equalTo(18)
        }
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(roleLabel)
        stackView.addArrangedSubview(jobLabel)

//        avatarView.snp.makeConstraints { make in
//            make.centerY.equalToSuperview()
//            make.right.equalTo(nameLabel.snp.left).offset(-3)
//            make.width.height.equalTo(18)
//        }

        contentView.mk.setBottomLine(color: .lineae, left: 8)
    }
}
