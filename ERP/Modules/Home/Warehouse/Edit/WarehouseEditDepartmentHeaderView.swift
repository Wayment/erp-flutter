//
//  WarehouseEditDepartmentHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditDepartmentHeaderView: UIView {
    
    private lazy var firstLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "部门名称")
        label.textAlignment = .center
        label.mk.setLeftLine(color: .white)
        return label
    }()
    private lazy var secondLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "上级部门")
        label.mk.setLeftLine(color: .white)
        label.textAlignment = .center
        return label
    }()
    private lazy var thirdLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18, text: "负责人")
        label.mk.setLeftLine(color: .white)
        label.textAlignment = .center
        return label
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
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

private extension WarehouseEditDepartmentHeaderView {
    func setupUI() {
        addSubview(stackView)
        
        stackView.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength-32-36)
        }
        stackView.addArrangedSubview(firstLabel)
        stackView.addArrangedSubview(secondLabel)
        stackView.addArrangedSubview(thirdLabel)
    }
}
