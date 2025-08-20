//
//  OrderDetailContentGoodsHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailContentGoodsHeaderView: UIView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            orderNoLabel.text = "订单号:\(model.orderNumber)"
            statusLabel.text = model.status.rawValue.erp.commonDataLabel(.business_order_status)
            switch model.status {
            case .complte:
                statusLabel.textColor = .t11
            case .cancle:
                statusLabel.textColor = .hex(0xFF770B)
            }
        }
    }
    
    private lazy var orderNoLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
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
    
    private lazy var statusLabel: UILabel = {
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

private extension OrderDetailContentGoodsHeaderView {
    func setupUI() {
        mk.setBottomLine(color: .lineae)
        
        addSubview(orderNoLabel)
        addSubview(copyButton)
        addSubview(statusLabel)
        
        orderNoLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        
        copyButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(orderNoLabel.snp.right).offset(4)
        }
        
        statusLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}
