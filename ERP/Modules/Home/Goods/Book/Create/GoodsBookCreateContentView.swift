//
//  GoodsBookCreateContentView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateContentView: AutoLayoutScrollView {
    
    var selectedGoods: GoodsModel? {
        didSet {
            addItemView.model = selectedGoods
            amountItemView.maxCount = selectedGoods?.stock ?? 0
        }
    }
    
    /// 有值代表编辑
    var reservationDetail: ReservationModel? {
        didSet {
            guard let reservationDetail else { return }
            
            nameItemView.textField.text = reservationDetail.sallesCustomerName
            phoneItemView.textField.text = reservationDetail.sallesCustomerMobile
            priceItemView.textField.text = "\(reservationDetail.salesPrice)"
            amountItemView.amount = reservationDetail.salesNum
            if let reservationChannel = reservationDetail.reservationChannel, !reservationChannel.isEmpty {
                sellItemView.selectedValue = reservationChannel
            }
            
            if let salesId = reservationDetail.salesId, let salesName = reservationDetail.salesName {
                let saler = UserInfoModel(userId: salesId, nickName: salesName)
                sellerItemView.selectedSaff = saler
            }
            if let deliveryMothd = reservationDetail.deliveryMothd, !deliveryMothd.isEmpty {
                expressItemView.selectedValue = deliveryMothd
            }
            remarkItemView.textView.text = reservationDetail.remark
        }
    }
    
    lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var addItemView: GoodsBookCreateAddView = {
        let view = GoodsBookCreateAddView()
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectGoods()
        }
        return view
    }()
    
    private lazy var nameItemView: GoodsBookCreateInputView = {
        let view = GoodsBookCreateInputView()
        view.titleLabel.text = "销售客户"
        view.textField.placeholder = "请填写销售客户"
        return view
    }()
    private lazy var phoneItemView: GoodsBookCreateInputView = {
        let view = GoodsBookCreateInputView()
        view.titleLabel.text = "客户电话"
        view.textField.placeholder = "请填写客户电话"
        view.textField.keyboardType = .numberPad
        view.textField.maxCount = 11
        return view
    }()
    
    private lazy var priceItemView: GoodsBookCreatePriceView = {
        let view = GoodsBookCreatePriceView()
        view.titleLabel.text = "预定金额"
        return view
    }()
    
    private lazy var amountItemView: GoodsBookCreateCountView = {
        let view = GoodsBookCreateCountView()
        view.titleLabel.text = "预定数量"
        return view
    }()
    
    private lazy var sellItemView: GoodsBookCreateTagsView = {
        let view = GoodsBookCreateTagsView()
        view.titleLabel.text = "销售渠道"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .business_reservation_channel)
        return view
    }()
    private lazy var sellerItemView: GoodsBookCreateSelectView = {
        let view = GoodsBookCreateSelectView()
        view.titleLabel.text = "销售员"
        view.textField.placeholder = "请选择销售员"
        view.mk.addTapGesture {[weak self] _ in
            self?.handleSelectSaler()
        }
        return view
    }()
    private lazy var expressItemView: GoodsBookCreateTagsView = {
        let view = GoodsBookCreateTagsView()
        view.titleLabel.text = "配送方式"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        view.dictList = CommonDataManager.shared.getDictList(type: .delivery_mothd)
        return view
    }()
    
    private lazy var remarkItemView: GoodsExportCreateRemarkView = {
        let view = GoodsExportCreateRemarkView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 200))
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func getAskBody() -> ReservationBody? {
        var body = ReservationBody()
        guard let selectedGoods = addItemView.model else {
            ToastManager.showText("请选择商品")
            return nil
        }
        body.erpProductId = selectedGoods.erpProductId
        body.sallesCustomerName = nameItemView.textField.text
        body.sallesCustomerMobile = phoneItemView.textField.text
        
        guard let priceText = priceItemView.textField.text, let price = Double(priceText) else {
            ToastManager.showText("请填写预定金额")
            return nil
        }
        body.salesPrice = price
        
        body.salesNum = amountItemView.amount
        body.reservationChannel = sellItemView.selectedValue
        body.salesId = sellerItemView.selectedSaff?.userId
        body.deliveryMothd = expressItemView.selectedValue
        body.remark = remarkItemView.textView.text
        
        
        return body
    }
}

private extension GoodsBookCreateContentView {
    func setupUI() {
        alwaysBounceVertical = true
        contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(addItemView)
        stackView.addArrangedSubview(nameItemView)
        stackView.addArrangedSubview(phoneItemView)
        
        stackView.addArrangedSubview(priceItemView)
        stackView.addArrangedSubview(amountItemView)
        stackView.addArrangedSubview(sellItemView)
        stackView.addArrangedSubview(sellerItemView)
        stackView.addArrangedSubview(expressItemView)

        stackView.addArrangedSubview(remarkItemView)

        customLayoutScrollView()
    }
    
    func handleSelectGoods() {
        SceneManager.singleChoiceGoods(defaultId: addItemView.model?.erpProductId, isOnlyOn: true) { goods in
            self.amountItemView.maxCount = goods.stock
            self.addItemView.model = goods
        }
    }
    
    func handleSelectSaler() {
        SceneManager.singleChoiceStaff(.saler, defaultUser: sellerItemView.selectedSaff) {[weak self] staff in
            self?.sellerItemView.selectedSaff = staff
        }
    }
    
}
