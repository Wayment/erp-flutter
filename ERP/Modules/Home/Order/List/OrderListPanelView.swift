//
//  OrderListPanelView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class OrderListPanelView: UIView {
    
    var orderStatis: OrderStatisModel? {
        didSet {
            guard let orderStatis else { return }
            
            orderCountItemView.valueText = "\(orderStatis.orderNum)"
            salesAmountItemView.valueText = (orderStatis.orderAmout/10000.0).dollorString()
            goodsAmountItemView.valueText = "\(orderStatis.productNum)"
            profitAmountItemView.valueText = "\((orderStatis.grossMargin/10000.0).dollorString())"
        }
    }
    
    private lazy var contentView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.layer.contents = UIImage(named: "goods_panel_bg")?.cgImage
        return view
    }()
    
    private lazy var orderCountItemView: GoodsExportPanelItemView = {
        let view = GoodsExportPanelItemView(infoType: .orderCount)
        view.clickBlock = {[weak self] type in
            self?.handleClickType(type)
        }
        return view
    }()
    
    private lazy var salesAmountItemView: GoodsExportPanelItemView = {
        let view = GoodsExportPanelItemView(infoType: .salesAmount)
        view.clickBlock = {[weak self] type in
            self?.handleClickType(type)
        }
        return view
    }()
    
    private lazy var goodsAmountItemView: GoodsExportPanelItemView = {
        let view = GoodsExportPanelItemView(infoType: .goodsAmount)
        view.clickBlock = {[weak self] type in
            self?.handleClickType(type)
        }
        return view
    }()
    
    private lazy var profitAmountItemView: GoodsExportPanelItemView = {
        let view = GoodsExportPanelItemView(infoType: .profitAmount)
        view.clickBlock = {[weak self] type in
            self?.handleClickType(type)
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

private extension OrderListPanelView {
    func setupUI() {
        backgroundColor = .white
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 6, left: 12, bottom: 6, right: 12))
        }
        
        contentView.addArrangedSubview(orderCountItemView)
        contentView.addArrangedSubview(salesAmountItemView)
        contentView.addArrangedSubview(goodsAmountItemView)
        contentView.addArrangedSubview(profitAmountItemView)
    }
    
    func handleClickType(_ infoType: OrderListSheetInfoType) {
        guard let orderStatis else { return }
        let vc = OrderListSheetInfoViewController(infoType: infoType, orderStatis: orderStatis)
        vc.customPresent()
    }
}

fileprivate class GoodsExportPanelItemView: UIView {
    
    var clickBlock: ((_ type: OrderListSheetInfoType) -> ())?
        
     var infoType: OrderListSheetInfoType
    
    var valueText: String? {
        didSet {
            bottomLabel.text = valueText
        }
    }
    
    lazy var topLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .white)
        return label
    }()
    
    lazy var bottomLabel: UILabel = {
        let label = UILabel(font: .medium(15), textColor: .white)
        return label
    }()
    
    lazy var unitLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .white)
        return label
    }()
    
    init(infoType: OrderListSheetInfoType) {
        self.infoType = infoType
        super.init(frame: .zero)
        
        addSubview(topLabel)
        addSubview(bottomLabel)
        addSubview(unitLabel)
        
        topLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.centerX.equalToSuperview().offset(4)
        }
        bottomLabel.snp.makeConstraints { make in
            make.bottom.equalTo(-10)
            make.centerX.equalToSuperview()
        }
        unitLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bottomLabel.snp.bottom).offset(-4)
            make.left.equalTo(bottomLabel.snp.right).offset(2)
        }
        
        switch infoType {
        case .orderCount:
            topLabel.text = "订单数 >"
            bottomLabel.text = "0"
            unitLabel.text = "单"
        case .salesAmount:
            topLabel.text = "销售金额 >"
            bottomLabel.text = "0"
            unitLabel.text = "万"
        case .goodsAmount:
            topLabel.text = "商品数 >"
            bottomLabel.text = "0"
            unitLabel.text = "件"
        case .profitAmount:
            topLabel.text = "利润金额 >"
            bottomLabel.text = "0"
            unitLabel.text = "万"
        }
        
        mk.addTapGesture {[weak self] _ in
            guard let self else { return }
            self.clickBlock?(self.infoType)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
}
