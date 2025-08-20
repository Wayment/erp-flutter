//
//  CategorySelectSecondViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit


class CategorySelectSecondViewCell: UITableViewCell, Reusable {

    var model: GoodsCategoryModel? {
        didSet {
            guard let model else { return }
            titleLabel.text = model.categoryName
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
        let label = UILabel(font: .medium(14), textColor: .t44)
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

private extension CategorySelectSecondViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .hex(0xF9F9F9)
        
        contentView.addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
    }
}
