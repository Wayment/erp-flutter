//
//  RoleEditDataConfigView.swift
//  ERP
//
//  Created by wyman on 2025/3/20.
//

import UIKit
import MarkhorKit

class RoleEditDataConfigView: UIView {
    
    var updateHeightBlock: ((_ height: CGFloat) -> ())?
    
    var roldeModel: UserRoleModel? {
        didSet {
            guard let roldeModel else { return }
            outboundItemView.defalutSingleDictValue = roldeModel.outboundRole
            salesPriceItemView.defalutSingleDictValue = roldeModel.salesPriceRole
            transPriceItemView.defalutSingleDictValue = roldeModel.transactionPriceRole
            costPriceItemView.defalutSingleDictValue = roldeModel.costPriceRole
            counterPriceItemView.defalutSingleDictValue = roldeModel.counterPriceRole
            tradePriceItemView.defalutSingleDictValue = roldeModel.tradePriceRole
            productItemView.defalutSingleDictValue = roldeModel.productRole
            pendingListingRoleItemView.defalutSingleDictValue = Int(roldeModel.pendingListingRole) ?? -1
            
            var clientIndexs: [Int] = []
            if roldeModel.productSourceCustomerRole == 1 {
                clientIndexs.append(0)
            }
            if roldeModel.salesCustomerRole == 1 {
                clientIndexs.append(1)
            }
            clientItemView.defalutIndexList = clientIndexs
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        label.text = "数据权限配置"
        return label
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var outboundItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .outboundRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    
    private lazy var salesPriceItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .salesPriceRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var transPriceItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .transactionPriceRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var costPriceItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .costPriceRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var counterPriceItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .counterPriceRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var tradePriceItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .tradePriceRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var productItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .productRole)
        view.updateHeightBlock = {[weak self] isManual in
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var pendingListingRoleItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .pendingListingRole)
        view.updateHeightBlock = {[weak self] isManual in
            self?.handleUpdateHeight()
        }
        return view
    }()
    private lazy var clientItemView: RoleEditDataConfigItemView = {
        let view = RoleEditDataConfigItemView(itemType: .clientRole)
        view.updateHeightBlock = {[weak self] isManual in
            guard isManual else { return }
            self?.handleUpdateHeight()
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

    /// 构建数据权限面板
    func updateHeader(salesList: [CommonDictModel], priceList: [CommonDictModel], goodsList: [CommonDictModel]) {
        outboundItemView.dataList = salesList
        
        salesPriceItemView.dataList = priceList
        transPriceItemView.dataList = priceList
        costPriceItemView.dataList = priceList
        counterPriceItemView.dataList = priceList
        tradePriceItemView.dataList = priceList
        
        productItemView.dataList = goodsList
        pendingListingRoleItemView.dataList = CommonDictModel.boolList()
        clientItemView.setupClinetData()
    }
    
    func getConfigData() -> RoleBody? {
        var body = RoleBody()
        guard let outboundData = outboundItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(outboundItemView.itemType.title)")
            return nil
        }
        body.outboundRole = Int(outboundData.dictValue)
        
        guard let salesPriceData = salesPriceItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(salesPriceItemView.itemType.title)")
            return nil
        }
        body.salesPriceRole = Int(salesPriceData.dictValue)
        
        guard let transPriceData = transPriceItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(transPriceItemView.itemType.title)")
            return nil
        }
        body.transactionPriceRole = Int(transPriceData.dictValue)
        
        guard let costPriceData = costPriceItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(costPriceItemView.itemType.title)")
            return nil
        }
        body.costPriceRole = Int(costPriceData.dictValue)
        
        guard let counterPriceData = counterPriceItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(counterPriceItemView.itemType.title)")
            return nil
        }
        body.counterPriceRole = Int(counterPriceData.dictValue)
        
        guard let tradePriceData = tradePriceItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(tradePriceItemView.itemType.title)")
            return nil
        }
        body.tradePriceRole = Int(tradePriceData.dictValue)
        
        guard let productPriceData = productItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(productItemView.itemType.title)")
            return nil
        }
        body.productRole = Int(productPriceData.dictValue)
        
        guard let pendingListingRoleData = pendingListingRoleItemView.getSelectedDictData().first else {
            ToastManager.showText("请配置\(pendingListingRoleItemView.itemType.title)")
            return nil
        }
        body.pendingListingRole = pendingListingRoleData.dictValue
        
        let (productSourceCustomerRole, salesCustomerRole) = clientItemView.getClientData()
        body.productSourceCustomerRole = productSourceCustomerRole
        body.salesCustomerRole = salesCustomerRole
        
        return body
    }
    
}

private extension RoleEditDataConfigView {
    func setupUI() {
        backgroundColor = .mainBackground
        addSubview(titleLabel)
        addSubview(stackView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        stackView.snp.makeConstraints { make in
            make.top.equalTo(52)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
        }
        
        stackView.addArrangedSubview(outboundItemView)
        stackView.addArrangedSubview(salesPriceItemView)
        stackView.addArrangedSubview(transPriceItemView)
        stackView.addArrangedSubview(costPriceItemView)
        stackView.addArrangedSubview(counterPriceItemView)
        stackView.addArrangedSubview(tradePriceItemView)
        stackView.addArrangedSubview(productItemView)
        stackView.addArrangedSubview(pendingListingRoleItemView)
        stackView.addArrangedSubview(clientItemView)

    }
    
    func handleUpdateHeight() {
        MKMainAsync(after: 0.1) {
            let stackHeight = self.stackView.frame.height
            self.updateHeightBlock?(52+stackHeight)
        }
    }
}
