//
//  OrderDetailContentView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailContentView: AutoLayoutScrollView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            goodsView.model = model
            panelView.model = model
        }
    }
    
    private lazy var goodsView: OrderDetailContentGoodsView = {
        let view = OrderDetailContentGoodsView()
        view.updateContentHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var panelView: OrderDetailContentPanelView = {
        let view = OrderDetailContentPanelView()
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

private extension OrderDetailContentView {
    func setupUI() {
        alwaysBounceVertical = true
        containView.addSubview(goodsView)
        containView.addSubview(panelView)
        
        goodsView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(12)
        }
        
        panelView.snp.makeConstraints { make in
            make.top.equalTo(goodsView.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-12)
        }
        
        customLayoutScrollView()
    }
}
