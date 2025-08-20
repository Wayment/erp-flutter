//
//  OrderListViewCellFooterView.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit

class OrderListViewCellFooterView: UIView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            let clinetAttar1 = NSAttributedString(string: "客户名称：", font: .regular(12), textColor: .ta9)
            let clinetAttar2 = NSAttributedString(string: "\(model.sallesCustomerName)", font: .regular(12), textColor: .t11)
            clientLabel.attributedText = clinetAttar1 + clinetAttar2
            let salerAttar1 = NSAttributedString(string: "销售员：", font: .regular(12), textColor: .ta9, paragraphStyle: nil)
            let salerAttar2 = NSAttributedString(string: "\(model.salesName)", font: .regular(12), textColor: .t11, paragraphStyle: nil)
            salerLabel.attributedText = salerAttar1 + salerAttar2
            let logisAttar1 = NSAttributedString(string: "物流：", font: .regular(12), textColor: .ta9, paragraphStyle: nil)
            let deliveryMothdName = model.deliveryMothd.erp.commonDataLabel(.delivery_mothd) ?? ""
            let logistAtta2 = NSAttributedString(string: "\(deliveryMothdName)", font: .regular(12), textColor: .t11, paragraphStyle: nil)
            logisticsLabel.attributedText = logisAttar1 + logistAtta2
            
            timeLabel.text = model.salesTime
            
            let priceAttr1 = NSAttributedString(string: "共\(model.productNum)件，合计：", font: .regular(14), textColor: .t11)
            let priceAttr2 = NSAttributedString(string: "¥", font: .regular(12), textColor: .t11)
            let priceAttr3 = NSAttributedString(string: "\(model.orderAmount.dollorString())", font: .medium(18), textColor: .t11)
            priceLabel.attributedText = priceAttr1+priceAttr2+priceAttr3
            
            let departAttar1 = NSAttributedString(string: "出库部门：", font: .regular(12), textColor: .ta9)
            let departAttar2 = NSAttributedString(string: "\(model.deptName)", font: .regular(12), textColor: .t11)
            deaprtLabel.attributedText = departAttar1 + departAttar2
        }
    }
    
    private lazy var hStackView: UIStackView = {
        let view = UIStackView.HFillStack(spacing: 0)
        return view
    }()
    
    private lazy var clientLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .left
        return label
    }()
    private lazy var salerLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        return label
    }()
    private lazy var logisticsLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .right
        return label
    }()
    
    private lazy var timeLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .ta9)
        return label
    }()
    
    private lazy var priceLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var deaprtLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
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

private extension OrderListViewCellFooterView {
    func setupUI() {
        mk.setBottomLine(color: .lineae, bottom: 44+24)

        addSubview(timeLabel)
        addSubview(priceLabel)
        addSubview(hStackView)
        addSubview(deaprtLabel)
        
        timeLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-56-24)
        }
        priceLabel.snp.makeConstraints { make in
            make.right.equalTo(-12)
            make.bottom.equalTo(-56-24)
        }
        hStackView.snp.makeConstraints { make in
            make.bottom.equalTo(-12-24)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(16)
        }
        deaprtLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-12)
        }
        
        hStackView.addArrangedSubview(clientLabel)
        hStackView.addArrangedSubview(salerLabel)
        hStackView.addArrangedSubview(logisticsLabel)
    }
}
