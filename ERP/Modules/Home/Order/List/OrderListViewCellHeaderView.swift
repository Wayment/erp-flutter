//
//  OrderListViewCellHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit

class OrderListViewCellHeaderView: UIView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            orderNoLabel.text = "订单号:\(model.orderNumber)"
            let salesTypeText = model.salesType.rawValue.erp.commonDataLabel(.business_sales_type) ?? ""
            if model.salesType == .other {
                let wAttr1 = NSAttributedString(string: "\(salesTypeText)", font: .semibold(14), textColor: .t11)
                warehouseLabel.attributedText = wAttr1
            } else {
                let channelText = model.salesChannel.erp.commonDataLabel(.business_reservation_channel) ?? ""
                let wAttr1 = NSAttributedString(string: "\(salesTypeText)-", font: .semibold(14), textColor: .t11)
                let wAttr2 = NSAttributedString(string: channelText, font: .semibold(14), textColor: .theme)
                warehouseLabel.attributedText = wAttr1+wAttr2
            }

        }
    }
    
    private lazy var orderNoLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t18)
        return label
    }()
    
    private lazy var copyButton: UIButton = {
        let btn = UIButton(type: .custom)
//        btn.setTitle("复制", for: .normal)
//        btn.setTitleColor(.ta9, for: .normal)
//        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "common_text_copy"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let text = self?.model?.orderNumber else { return }
            UIPasteboard.general.string = text
            ToastManager.showText("复制成功")
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var warehouseLabel: UILabel = {
        let label = UILabel(font: .semibold(14), textColor: .t11)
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

private extension OrderListViewCellHeaderView {
    func setupUI() {
        mk.setBottomLine(color: .lineae)
        
        addSubview(orderNoLabel)
        addSubview(copyButton)
        addSubview(warehouseLabel)
        
        orderNoLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        
        copyButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(orderNoLabel.snp.right).offset(4)
        }
        
        warehouseLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}
