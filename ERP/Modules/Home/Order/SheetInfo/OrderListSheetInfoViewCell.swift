//
//  OrderListSheetInfoViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit


class OrderListSheetInfoViewCell: UITableViewCell, Reusable {

    var model: OrderListSheetInfoViewModel? {
        didSet {
            guard let model else { return }
            typeLabel.text = model.name
            valueLabel.text = model.value
        }
    }
    
    private lazy var typeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var valueLabel: UILabel = {
        let label = UILabel(font: .semibold(14), textColor: .t11)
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

private extension OrderListSheetInfoViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        
        contentView.addSubview(typeLabel)
        contentView.addSubview(valueLabel)
        
        typeLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        valueLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
        
        contentView.mk.setBottomLine(color: .lineae, left: 12, right: 12)
    }
}
