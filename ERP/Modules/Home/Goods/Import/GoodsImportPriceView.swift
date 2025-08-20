//
//  GoodsImportPriceView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportPriceView: GoodsImportBasePartView {
    
    lazy var costItemView: GoodsImportItemPriceView = {
        let view = GoodsImportItemPriceView()
        view.titleLabel.text = "成本价"
        view.placeholder = "请输入成本价"
        view.isRequired = true
        view.invalidTipText = "请输入成本价"
        return view
    }()
    
    lazy var counterlItemView: GoodsImportItemPriceView = {
        let view = GoodsImportItemPriceView()
        view.titleLabel.text = "专柜价"
        view.placeholder = "请输入专柜价"
        return view
    }()
    
    lazy var salesItemView: GoodsImportItemPriceView = {
        let view = GoodsImportItemPriceView()
        view.titleLabel.text = "销售价"
        view.placeholder = "请输入销售价"
        return view
    }()
    
    lazy var tradeItemView: GoodsImportItemPriceView = {
        let view = GoodsImportItemPriceView()
        view.titleLabel.text = "同行价"
        view.placeholder = "请输入同行价"
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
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

private extension GoodsImportPriceView {
    func setupUI() {
        titleLabel.text = "价格信息"
        tipTitle = "为必填"
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44+52*4))
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.bottom.right.equalToSuperview()
        }
        
        stackView.addArrangedSubview(costItemView)
        stackView.addArrangedSubview(counterlItemView)
        stackView.addArrangedSubview(salesItemView)
        stackView.addArrangedSubview(tradeItemView)
    }
}
