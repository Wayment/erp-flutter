//
//  StocktakingCreateViewCell.swift
//  ERP
//
//  Created by wyman on 2025/2/19.
//

import UIKit
import MarkhorKit


class StocktakingCreateViewCell: UITableViewCell, Reusable {

    var model: StocktakingWarehouseModel? {
        didSet {
            guard let model else { return }
            titleLabel.text = "\(model.warehouseName)(\(model.stockNum))"
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            if isCustomSelected {
                titleLabel.textColor = .theme
                selectedTagView.isHidden = false
            } else {
                titleLabel.textColor = .t11
                selectedTagView.isHidden = true
            }
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var selectedTagView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "cell_multi_selected"))
        view.isHidden = true
        return view
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension StocktakingCreateViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.mk.setTopLine(color: .lineae, left: 12, right: 12)
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(selectedTagView)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        selectedTagView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}
