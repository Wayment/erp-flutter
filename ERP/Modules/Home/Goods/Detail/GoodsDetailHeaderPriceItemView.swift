//
//  GoodsDetailHeaderPriceItemView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

enum GoodsDetailHeaderPriceItemType {
    case cost
    case origin
    case sell
    case peer
    
    var title: String {
        switch self {
        case .cost:
            return "成本价(元)"
        case .origin:
            return "专柜价(元)"
        case .sell:
            return "销售价(元)"
        case .peer:
            return "同行价(元)"
        }
    }
    
    var iconName: String {
        switch self {
        case .cost:
            return "detail_price_cost"
        case .origin:
            return "detail_price_origin"
        case .sell:
            return "detail_price_sell"
        case .peer:
            return "detail_price_peer"
        }
    }
}

class GoodsDetailHeaderPriceItemView: UIView {
    
    private var itemType: GoodsDetailHeaderPriceItemType
    
    var amountText: String? {
        didSet {
            if let amountText, amountText.count > 0 {
                amountLabel.text = amountText
            } else {
                amountLabel.text = "-"
            }
        }
    }
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: itemType.iconName))
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .ta9)
        label.text = itemType.title
        return label
    }()
    
    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .semibold(16), textColor: .t11)
        label.text = "-"
        return label
    }()

    init(itemType: GoodsDetailHeaderPriceItemType) {
        self.itemType = itemType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension GoodsDetailHeaderPriceItemView {
    func setupUI() {
        addSubview(iconView)
        addSubview(titleLabel)
        addSubview(amountLabel)
        iconView.snp.makeConstraints { make in
            make.left.equalTo(16)
            make.centerY.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(64)
        }
        amountLabel.snp.makeConstraints { make in
            make.top.equalTo(37)
            make.left.equalTo(64)
        }
    }
}
