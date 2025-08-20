//
//  PersonSelectViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit


class PersonSelectViewCell: UITableViewCell, Reusable {

    var model: UserInfoModel? {
        didSet {
            guard let model else { return }
            titleLabel.text = model.nickName
            disableLabel.isHidden = !model.isBlock
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            if isCustomSelected {
                titleLabel.textColor = .theme
            } else {
                titleLabel.textColor = .t18
            }
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    
    private lazy var disableLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .mainRed)
        label.text = "冻结"
        label.isHidden = true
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

private extension PersonSelectViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(disableLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        disableLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
        
        contentView.mk.setBottomLine(color: .lineae, left: 12)
    }
}
