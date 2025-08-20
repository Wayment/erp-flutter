//
//  GoodsBookCreateCountView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateCountView: GoodsBookCreateBaseItemView {
    
    var amount: Int {
        get {
            return amountView.count
        }
        set {
            amountView.count = newValue
        }
    }
    
    var maxCount: Int {
        get {
            return amountView.maxCount
        }
        set {
            amountView.maxCount = newValue
            amount = min(maxCount, 1)
        }
    }
    
    private lazy var amountView: AmountOperationView = {
        let view = AmountOperationView()
        view.minusFailBlock = {[weak self] minCount in
            guard let self else { return }
            guard self.amount > 0 else { return }
            ToastManager.showText("当前商品数量无法少于\(minCount)")
        }
        view.addFailBlock = {[weak self] _ in
            guard let self else { return }
            guard self.amount > 0 else { return }
            ToastManager.showText("超过当前数量无法增加")
        }
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }


}

private extension GoodsBookCreateCountView {
    func setupUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        addSubview(amountView)
        amountView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
            make.size.equalTo(CGSize(width: 112, height: 32))
        }
    }
}
