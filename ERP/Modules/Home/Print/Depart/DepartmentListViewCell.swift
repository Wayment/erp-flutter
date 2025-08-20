//
//  DepartmentListViewCell.swift
//  ERP
//
//  Created by wyman on 2025/5/10.
//

import UIKit
import MarkhorKit


class DepartmentListViewCell: UICollectionViewCell, Reusable {

    var model: DeptTreeModel? {
        didSet {
            titleLabel.text = model?.label
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension DepartmentListViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.mk.setBottomLine(color: .lineae, left: 12, right: 12)
        
        contentView.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
    }
}
