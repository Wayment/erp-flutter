//
//  OrderCancleContentView.swift
//  ERP
//
//  Created by wyman on 2025/4/14.
//

import UIKit
import MarkhorKit
import RxRelay

class OrderCancleContentView: AutoLayoutScrollView {
    
    let changeSelectRelay = PublishRelay<(Int)>()
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            goodsView.model = model
        }
    }
    
    var selectedGoodsIds: [Int] {
        return Array(goodsView.selectedGoodsIds)
    }
    
    private lazy var goodsView: OrderDetailContentGoodsView = {
        let view = OrderDetailContentGoodsView()
        view.isSelectMode = true
        view.changeSelectRelay = changeSelectRelay
        view.updateContentHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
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

    func selectAll(_ isSelcted: Bool) {
        goodsView.selectAll(isSelcted)
    }
}

private extension OrderCancleContentView {
    func setupUI() {
        alwaysBounceVertical = true
        containView.addSubview(goodsView)
        goodsView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-12)
        }
        customLayoutScrollView()
    }
}
