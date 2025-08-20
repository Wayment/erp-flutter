//
//  OrderListSheetInfoAmountView.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit

class OrderListSheetInfoAmountView: UICollectionViewCell, Reusable {
    
    var model: OrderListSheetInfoViewModel? {
        didSet {
            guard let model else { return }
            titleLabel.text = model.name
            amountLabel.text = model.value
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .ta9)
        return label
    }()
    
    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .semibold(16), textColor: .t11)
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

private extension OrderListSheetInfoAmountView {
    func setupUI() {
        addSubview(titleLabel)
        addSubview(amountLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.centerX.equalToSuperview()
        }
        amountLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(1)
            make.centerX.equalToSuperview()
        }
    }
}
