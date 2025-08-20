//
//  GoodsExportCreateBottomView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsExportCreateBottomView: UIView {
    
    let confirmRelay = PublishRelay<Void>()
    
    var model: String? {
        didSet {
            detailLabel.text = "共2件，合计："
        }
    }
    /// 订单修改数据
    var orderModel: OrderModel? {
        didSet {
            guard let _ = orderModel else { return }
            confirmButton.setTitle("保存", for: .normal)
        }
    }
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("去开单", for: .normal)
        btn.rx.tap.bind(to: confirmRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var detailLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        updateTotal(0, price: 0)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func updateTotal(_ count: Int, price: Double) {
        let attr1 = NSAttributedString(string: "共", font: .regular(11), textColor: .t44)
        let attr2 = NSAttributedString(string: "\(count)", font: .medium(11), textColor: .theme)
        let attr3 = NSAttributedString(string: "件，合计：", font: .regular(11), textColor: .t44)
        let attr4 = NSAttributedString(string: "¥", font: .regular(12), textColor: .theme)
        let attr5 = NSAttributedString(string: price.dollorString(), font: .medium(20), textColor: .theme)
        detailLabel.attributedText = attr1+attr2+attr3+attr4+attr5
    }

}

private extension GoodsExportCreateBottomView {
    func setupUI() {
        backgroundColor = .white
        addSubview(confirmButton)
        addSubview(detailLabel)
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(7)
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 108, height: 40))
        }
        detailLabel.snp.makeConstraints { make in
            make.centerY.equalTo(confirmButton)
            make.left.equalTo(12)
        }
    }
}
