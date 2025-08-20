//
//  OrderDetailContentPanelView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailContentPanelView: UIView {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            exportTypeItemView.valueText = model.salesType.rawValue.erp.commonDataLabel(.business_sales_type)
            salechannelItemView.valueText = model.salesChannel.erp.commonDataLabel(.business_reservation_channel)
            payTypeItemView.valueText = model.payType.erp.commonDataLabel(.pay_type)

            clientNameItemView.valueText = model.sallesCustomerName
            clientMobileItemView.valueText = model.sallesCustomerMobile
            
            salerTimeItemView.valueText = model.salesTime
            deliverTypeItemView.valueText = model.deliveryMothd.erp.commonDataLabel(.delivery_mothd)
            deliverCodeItemView.valueText = model.logisticsNo
            
            salerStaffItemView.valueText = model.salesName
            
            remarkItemView.valueText = model.remark
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private let exportTypeItemView = OrderDetailContentPanelTextView(title: "出库类型")
    private let salechannelItemView = OrderDetailContentPanelTextView(title: "销售渠道")
    private let payTypeItemView = OrderDetailContentPanelTextView(title: "收款方式")
    private let clientNameItemView = OrderDetailContentPanelTextView(title: "客户名称")
    private let clientMobileItemView = OrderDetailContentPanelTextView(title: "客户手机号")
    private let salerTimeItemView = OrderDetailContentPanelTextView(title: "出库时间")
    private let deliverTypeItemView = OrderDetailContentPanelTextView(title: "配送方式")
    private let deliverCodeItemView = OrderDetailContentPanelTextView(title: "物流单号")
    private let salerStaffItemView = OrderDetailContentPanelTextView(title: "销售员")
    private let remarkItemView = OrderDetailContentPanelTextView(title: "订单备注")


    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension OrderDetailContentPanelView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 6
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0))
        }
        
        stackView.addArrangedSubview(exportTypeItemView)
        stackView.addArrangedSubview(salechannelItemView)
        stackView.addArrangedSubview(payTypeItemView)
        stackView.addArrangedSubview(buildLineView())

        stackView.addArrangedSubview(clientNameItemView)
        stackView.addArrangedSubview(clientMobileItemView)
        stackView.addArrangedSubview(buildLineView())

        stackView.addArrangedSubview(salerTimeItemView)
        stackView.addArrangedSubview(deliverTypeItemView)
        stackView.addArrangedSubview(deliverCodeItemView)
        stackView.addArrangedSubview(buildLineView())
        
        stackView.addArrangedSubview(salerStaffItemView)
        stackView.addArrangedSubview(buildLineView())

        stackView.addArrangedSubview(remarkItemView)
    }
    
    func buildLineView() -> UIView {
        let lineView = UIView()
        lineView.snp.makeConstraints { make in
            make.height.equalTo(16)
        }
        lineView.mk.setTopLine(color: .lineae, height: 0.5, left: 12, right: 12, top: 8)
        return lineView
    }
}
