//
//  OrderDetailContentGoodsFooterView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailContentGoodsFooterView: UIView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            let attr1 = NSAttributedString(string: "共\(model.productNum)件，合计：", font: .regular(14), textColor: .t11)
            let attr2 = NSAttributedString(string: "¥", font: .regular(12), textColor: .t11)
            let attr3 = NSAttributedString(string: "\(model.orderAmount)", font: .medium(18), textColor: .t11)
            priceLabel.attributedText = attr1+attr2+attr3
        }
        
    }
    
    private lazy var priceLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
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

private extension OrderDetailContentGoodsFooterView {
    func setupUI() {
        mk.setTopLine(color: .lineae)

        addSubview(priceLabel)
        priceLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}
