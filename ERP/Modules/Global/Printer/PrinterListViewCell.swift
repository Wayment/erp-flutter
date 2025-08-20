//
//  PrinterListViewCell.swift
//  ERP
//
//  Created by wyman on 2025/5/6.
//

import UIKit
import MarkhorKit


class PrinterListViewCell: UITableViewCell, Reusable {

    var model: DiscoveredPrinterInfo? {
        didSet {
            guard let itemData = model?.printerItemData else { return }
            nameLabel.text = "打印机:\(itemData.modelName)"
        }
    }
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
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

private extension PrinterListViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        addSubview(nameLabel)
        nameLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        contentView.mk.setBottomLine(color: .lineae, left: 12, right: 12)
    }
}
