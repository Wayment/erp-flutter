//
//  GoodsListSheetInfoViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit


class GoodsListSheetInfoViewCell: UITableViewCell, Reusable {
    
    var infoType: GoodsListSheetInfoType = .stock

    var model: GoodsListStatisticsValueModel? {
        didSet {
            guard let model else { return }
            typeLabel.text = "\(model.label)"
            switch infoType {
            case .stock:
                valueLabel.text = "\(model.value)"
            case .stockCost:
                valueLabel.text = "￥\(model.value)"
            case .history:
                valueLabel.text = "\(model.value)"
            }
            if model.isKeyMark {
                typeLabel.font = .medium(14)
                typeLabel.textColor = .t18
                valueLabel.textColor = .theme
            } else {
                typeLabel.font = .regular(14)
                typeLabel.textColor = .t7f
                valueLabel.textColor = .t11
            }
        }
    }
    
    private lazy var typeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t7f)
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

private extension GoodsListSheetInfoViewCell {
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
