//
//  OrderLogHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/4/15.
//

import UIKit
import MarkhorKit

class OrderLogHeaderView: UIView {
    
    var order: OrderModel? {
        didSet {
            orderNoLabel.text = order?.orderNumber
        }
    }
    
    private lazy var contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var tagLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t11, text: "订单编号")
        return label
    }()
    
    private lazy var orderNoLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .ta9)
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

private extension OrderLogHeaderView {
    func setupUI() {
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        
        contentView.addSubview(tagLabel)
        contentView.addSubview(orderNoLabel)
        
        tagLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        orderNoLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
