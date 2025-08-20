//
//  GoodsExportCreateContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit
import SwiftyUserDefaults

class GoodsExportCreateContentView: AutoLayoutScrollView {
    
    var defaultGoods: GoodsModel? {
        didSet {
            guard let defaultGoods else { return }
            goodsItemView.addGoods([defaultGoods])
        }
    }
    
    var defaultSalesType: OrderSalesType? {
        didSet {
            if let defaultSalesType {
                typeItemView.selectedValue = defaultSalesType.rawValue
            } else {
                if let lastSalesTypeValue = Defaults[\.lastExportSalesType] {
                    typeItemView.selectedValue = lastSalesTypeValue
                } else {
                    typeItemView.selectedValue =  OrderSalesType.sale.rawValue
                }
            }
        }
    }
    /// 预定的数据
    var reserveModel: ReservationModel? {
        didSet {
            guard let reserveModel else { return }
            clientNameItemView.textField.text = reserveModel.sallesCustomerName
            clientPhoneItemView.textField.text = reserveModel.sallesCustomerMobile
            
            salesChannelItemView.selectedValue = reserveModel.reservationChannel
            if let salesId = reserveModel.salesId, let salesName = reserveModel.salesName {
                let saler = UserInfoModel(userId: salesId, nickName: salesName)
                salerItemView.selectedSaff = saler
            }
            methodItemView.selectedValue = reserveModel.deliveryMothd
            goodsItemView.reserveModel = reserveModel
            remarkItemView.textView.text = reserveModel.remark
        }
    }
    
    /// 订单修改数据
    var orderModel: OrderModel? {
        didSet {
            guard let orderModel else { return }
            typeItemView.selectedValue = orderModel.salesType.rawValue
            clientNameItemView.textField.text = orderModel.sallesCustomerName
            clientPhoneItemView.textField.text = orderModel.sallesCustomerMobile
            payTypeItemView.selectedValue = orderModel.payType
            salesChannelItemView.selectedValue = orderModel.salesChannel
            if orderModel.salesId > 0 {
                let saler = UserInfoModel(userId: orderModel.salesId, nickName: orderModel.salesName)
                salerItemView.selectedSaff = saler
            }
            methodItemView.selectedValue = orderModel.deliveryMothd
            goodsItemView.orderModel = orderModel
            remarkItemView.textView.text = orderModel.remark
        }
    }
    
    var updateGoodsPriceBlock: ((_ amount: Int, _ price: Double) -> ())?
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var titleItemView: GoodsExportCreateTitleView = {
        let view = GoodsExportCreateTitleView()
        return view
    }()
    
    private lazy var typeItemView: GoodsExportItemCreateTypeView = {
        let view = GoodsExportItemCreateTypeView()
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .business_sales_type)
        return view
    }()
    
    private lazy var clientNameItemView: GoodsBookCreateInputView = {
        let view = GoodsBookCreateInputView()
        view.titleLabel.text = "销售客户"
        view.textField.placeholder = "请填写销售客户"
        return view
    }()
    
    private lazy var clientPhoneItemView: GoodsBookCreateInputView = {
        let view = GoodsBookCreateInputView()
        view.titleLabel.text = "客户电话"
        view.textField.placeholder = "请填写客户电话"
        return view
    }()
    
    private lazy var payTypeItemView: GoodsBookCreateTagsView = {
        let view = GoodsBookCreateTagsView()
        view.isRequired = true
        view.titleLabel.text = "收款方式"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .pay_type)
        if let lastPayValue = Defaults[\.lastExportPayType] {
            view.selectedValue = lastPayValue
        } else {
            view.selectedValue = view.dictList.first?.dictValue
        }
        return view
    }()
    
    private lazy var salesChannelItemView: GoodsBookCreateTagsView = {
        let view = GoodsBookCreateTagsView()
        view.isRequired = true
        view.titleLabel.text = "销售渠道"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .business_reservation_channel)
        if let lastChannelValue = Defaults[\.lastExportChannelType] {
            view.selectedValue = lastChannelValue
        } else {
            view.selectedValue = view.dictList.first?.dictValue
        }
        return view
    }()
    
    private lazy var salerItemView: GoodsBookCreateSelectView = {
        let view = GoodsBookCreateSelectView()
        view.titleLabel.text = "销售员"
        view.textField.placeholder = "请选择销售员"
        view.selectedSaff = UserManager.shared.userInfo?.user
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectSaler()
        }
        return view
    }()
    
    private lazy var methodItemView: GoodsBookCreateTagsView = {
        let view = GoodsBookCreateTagsView()
        view.isRequired = true
        view.titleLabel.text = "配送方式"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .delivery_mothd)
        if let lastDeliveryValue = Defaults[\.lastExportDeliveryType] {
            view.selectedValue = lastDeliveryValue
        } else {
            view.selectedValue = view.dictList.first?.dictValue
        }
        return view
    }()
    
    private lazy var salerTimeItemView: GoodsBookCreateSelectView = {
        let view = GoodsBookCreateSelectView()
        view.isRequired = true
        view.titleLabel.text = "销售时间"
        view.textField.placeholder = "请选择"
        view.selectedDate = Date()
        view.mk.addTapGesture {[weak self] _ in
            self?.showSalerTimeDatePicker()
        }
        return view
    }()
    
    private lazy var goodsItemView: GoodsExportCreateGoodsView = {
        let view = GoodsExportCreateGoodsView()
        view.updateGoodsHeightBlock = {[weak self] _ in
            self?.customLayoutScrollView()
        }
        view.updateGoodsPriceBlock = {[weak self] (amount, price) in
            self?.updateGoodsPriceBlock?(amount, price)
        }
        return view
    }()
    
    private lazy var remarkItemView: GoodsExportCreateRemarkView = {
        let view = GoodsExportCreateRemarkView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func getBody() -> OrderBody? {
        var body = OrderBody()
        
        guard let salesType = typeItemView.selectedValue else {
            ToastManager.showText("请选择出库类型")
            return nil
        }
        body.salesType = salesType

        body.sallesCustomerName = clientNameItemView.textField.text
        if let mobile = clientPhoneItemView.textField.text {
            body.sallesCustomerMobile = mobile
        }
        guard let payType = payTypeItemView.selectedValue else {
            ToastManager.showText("请选择收款方式")
            return nil
        }
        body.payType = payType
        
        guard let salesChannel = salesChannelItemView.selectedValue else {
            ToastManager.showText("请选择销售渠道")
            return nil
        }
        body.salesChannel = salesChannel
        
        guard let saler = salerItemView.selectedSaff else {
            ToastManager.showText("请选择销售员")
            return nil
        }
        body.salesId = saler.userId
        
        guard let method = methodItemView.selectedValue else {
            ToastManager.showText("请选择配送方式")
            return nil
        }
        body.deliveryMothd = method
        
        body.salesTime = salerTimeItemView.selectedDate?.customDateFormat("yyyy-MM-dd")
        body.remark = remarkItemView.textView.text
        
        guard goodsItemView.dataList.count > 0 else {
            ToastManager.showText("请添加商品")
            return nil
        }
        
        let unInputList = goodsItemView.dataList.filter({ $0.inputPrice < 0 })
        guard unInputList.count == 0 else {
            ToastManager.showText("请输入销售价格")
            return nil
        }
        
        var goodsList: [OrderGoodsBody] = []
        goodsItemView.dataList.forEach { model in
            var goods = OrderGoodsBody()
            goods.erpProductId = model.goods.erpProductId
            goods.productAmount = model.inputPrice
            goods.productNum = model.amount
            goods.erpReservationId = model.reserveId
            goodsList.append(goods)
        }
        body.erpOrderLineList = goodsList
        
        saveLastValue()

        return body
    }

    func saveLastValue() {
        if let lastSalesType = typeItemView.selectedValue {
            Defaults[\.lastExportSalesType] = lastSalesType
        }
        if let lastPay = payTypeItemView.selectedValue {
            Defaults[\.lastExportPayType] = lastPay
        }
        if let lastChannel = salesChannelItemView.selectedValue {
            Defaults[\.lastExportChannelType] = lastChannel
        }
        if let lastDelivery = methodItemView.selectedValue {
            Defaults[\.lastExportDeliveryType] = lastDelivery
        }
    }
    
}

private extension GoodsExportCreateContentView {
    func setupUI() {
        alwaysBounceVertical = true
        contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(titleItemView)
        
        stackView.addArrangedSubview(typeItemView)
        stackView.addArrangedSubview(clientNameItemView)
        stackView.addArrangedSubview(clientPhoneItemView)
        stackView.addArrangedSubview(payTypeItemView)
        stackView.addArrangedSubview(salesChannelItemView)
        stackView.addArrangedSubview(salerItemView)
        stackView.addArrangedSubview(methodItemView)
        stackView.addArrangedSubview(salerTimeItemView)

        stackView.addArrangedSubview(goodsItemView)
        stackView.addArrangedSubview(remarkItemView)
        
        customLayoutScrollView()
    }
    
    func showSalerTimeDatePicker() {
        let datePickView = DatePickerView()
        datePickView.selectDate = salerTimeItemView.selectedDate
        datePickView.resultBlock = {[weak self] (date)  in
            self?.salerTimeItemView.selectedDate = date
        }
        datePickView.show()
    }
    
    func handleSelectSaler() {
        SceneManager.singleChoiceStaff(.saler, defaultUser: salerItemView.selectedSaff) {[weak self] staff in
            self?.salerItemView.selectedSaff = staff
        }
    }
    
}
