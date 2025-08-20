//
//  GoodsDetailHeaderPriceView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsDetailHeaderPriceView: UIView {
    
    let hidePriceRelay = PublishRelay<Bool>()
    
    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            costItemView.amountText = model.costPrice
            originItemView.amountText = model.counterPrice
            sellItemView.amountText = model.salesPrice
            peerItemView.amountText = model.tradePrice
        }
    }
    
    private lazy var backStackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var topStackView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.addArrangedSubview(costItemView)
        view.addArrangedSubview(originItemView)
        return view
    }()
    
    private lazy var bottomStackView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.addArrangedSubview(sellItemView)
        view.addArrangedSubview(peerItemView)
        view.mk.setTopLine(color: .lineae)
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var costItemView: GoodsDetailHeaderPriceItemView = {
        let view = GoodsDetailHeaderPriceItemView(itemType: .cost)
        return view
    }()
    private lazy var originItemView: GoodsDetailHeaderPriceItemView = {
        let view = GoodsDetailHeaderPriceItemView(itemType: .origin)
        view.mk.setLeftLine(color: .lineae, top: 20)
        return view
    }()
    private lazy var sellItemView: GoodsDetailHeaderPriceItemView = {
        let view = GoodsDetailHeaderPriceItemView(itemType: .sell)
        return view
    }()
    private lazy var peerItemView: GoodsDetailHeaderPriceItemView = {
        let view = GoodsDetailHeaderPriceItemView(itemType: .peer)
        view.mk.setLeftLine(color: .lineae, bottom: 20)
        return view
    }()
    
    private lazy var priceButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.backgroundColor = .white
        btn.setTitle("隐藏价格", for: .normal)
        btn.setTitle("显示价格", for: .selected)
        btn.setImage(UIImage(named: "goods_price_hide"), for: .normal)
        btn.setImage(UIImage(named: "goods_price_show"), for: .selected)
        btn.setTitleColor(.t85, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self else { return }
            self.priceButton.isSelected = !self.priceButton.isSelected
            self.handleHiddenPrice(self.priceButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsDetailHeaderPriceView {
    func setupUI() {
        backgroundColor = .white
        addSubview(backStackView)
        addSubview(priceButton)
        backStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 0, bottom: 44, right: 0))
        }
        priceButton.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(44)
        }
        backStackView.addArrangedSubview(topStackView)
        backStackView.addArrangedSubview(bottomStackView)
    }
    
    func handleHiddenPrice(_ isHidden: Bool) {
        backStackView.isHidden = isHidden
        hidePriceRelay.accept(self.priceButton.isSelected)
    }
}
