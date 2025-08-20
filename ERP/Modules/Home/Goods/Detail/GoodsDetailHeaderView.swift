//
//  GoodsDetailHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsDetailHeaderView: UIView {
    
    let copyRelay = PublishRelay<Void>()
    let bookRelay = PublishRelay<Void>()
    let hidePriceRelay = PublishRelay<Bool>()

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            goodsView.model = model
            priceInfoView.model = model
        }
    }
    
    private lazy var goodsView: GoodsDetailHeaderGoodsView = {
        let view = GoodsDetailHeaderGoodsView()
        view.model = nil
        return view
    }()
    
    private lazy var copyButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("复制商品", for: .normal)
        btn.setTitleColor(.t00, for: .normal)
        btn.setTitleColor(.tcc, for: .disabled)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "detail_tools_copy"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 2)
        btn.rx.tap.bind(to: copyRelay).disposed(by: rx.disposeBag)
        btn.isEnabled = UserManager.shared.permission.product.add
        return btn
    }()
    private lazy var bookButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("添加预定", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.setTitleColor(.tcc, for: .disabled)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "detail_tools_forecast"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 2)
        btn.mk.setLeftLine(color: .lineae, top: 4, bottom: 4)
        btn.rx.tap.bind(to: bookRelay).disposed(by: rx.disposeBag)
        btn.isEnabled = UserManager.shared.permission.reservation.add
        return btn
    }()
    
    private lazy var toolStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 0)
        view.mk.setTopLine(color: .lineae)
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var priceInfoView: GoodsDetailHeaderPriceView = {
        let view = GoodsDetailHeaderPriceView()
        view.hidePriceRelay.subscribe(onNext: {[weak self] isHidden in
            self?.handleHiddenPrice(isHidden)
        }).disposed(by: rx.disposeBag)
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: ScreenHelper.bounds)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsDetailHeaderView {
    func setupUI() {
        backgroundColor = .mainBackground
        addSubview(goodsView)
        addSubview(toolStackView)
        addSubview(priceInfoView)
        goodsView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
            make.height.equalTo(108)
        }
        toolStackView.snp.makeConstraints { make in
            make.top.equalTo(goodsView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        priceInfoView.snp.makeConstraints { make in
            make.top.equalTo(toolStackView.snp.bottom).offset(10)
            make.left.right.equalToSuperview()
            make.height.equalTo(151+44)
        }
        
        
        toolStackView.addArrangedSubview(copyButton)
        toolStackView.addArrangedSubview(bookButton)
    }
    
    func handleHiddenPrice(_ isHidden: Bool) {
        let totaleHeight: CGFloat = isHidden ? 44 : 151+44
        UIView.animate(withDuration: 0.15) {
            self.priceInfoView.snp.updateConstraints { make in
                make.height.equalTo(totaleHeight)
            }
            self.layoutIfNeeded()
        }
        hidePriceRelay.accept(isHidden)
    }
}
