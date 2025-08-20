//
//  StaffSectionHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffSectionHeaderView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t11)
        return label
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 2)
        return view
    }()
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .ta9, text: "姓名")
        return label
    }()
    
    private lazy var roleLabel: UILabel = {
        let label = UILabel(font: .regular(16), textColor: .ta9, text: "角色")
        return label
    }()
    
    private lazy var jobLabel: UILabel = {
        let label = UILabel(font: .regular(16), textColor: .ta9, text: "身份")
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StaffSectionHeaderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        addSubview(stackView)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        stackView.isHidden = true
        stackView.snp.makeConstraints { make in
            make.left.equalTo(28)
            make.right.equalTo(-12)
            make.bottom.equalTo(-12)
            make.height.equalTo(22)
        }
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(roleLabel)
        stackView.addArrangedSubview(jobLabel)

        mk.setBottomLine(color: .lineae, left: 8)
    }
}
