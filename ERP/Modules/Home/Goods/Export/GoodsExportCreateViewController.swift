//
//  GoodsExportCreateViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

class GoodsExportCreateViewController: BaseViewController {
    
    /// 出库类型
    var defaultSalesType: OrderSalesType?
    
    /// 预选择的商品
    var defaultGoods: GoodsModel?
    
    /// 预定的数据
    var reserveModel: ReservationModel?
    
    /// 订单修改数据
    var orderModel: OrderModel?
    
    private lazy var contentView: GoodsExportCreateContentView = {
        let view = GoodsExportCreateContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: GoodsExportCreateBottomView = {
        let view = GoodsExportCreateBottomView()
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        
        contentView.defaultGoods = defaultGoods
        contentView.defaultSalesType = defaultSalesType
        contentView.reserveModel = reserveModel
        contentView.orderModel = orderModel
        
        bottomView.orderModel = orderModel
        
    }

}

private extension GoodsExportCreateViewController {
    func setupUI() {
        title = "商品出库"
        if orderModel != nil {
            title = "修改订单"
        }
        view.addSubview(contentView)
        view.addSubview(bottomView)
        contentView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
            make.bottom.equalTo(bottomView.snp.top)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+54)
        }
    }

    func setupBind() {
        contentView.updateGoodsPriceBlock = {[weak self] (count, price) in
            self?.bottomView.updateTotal(count, price: price)
        }
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        guard var body = contentView.getBody() else { return }
        if let orderModel {
            body.erpOrderId = orderModel.erpOrderId
            body.updateTime = orderModel.updateTime
            handleModify(body)
        } else {
            handleCreate(body)
        }
    }
    
    func handleCreate(_ body: OrderBody) {
        ToastManager.showLoading()
        APIOrder.create(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("开单成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

    func handleModify(_ body: OrderBody) {
        ToastManager.showLoading()
        APIOrder.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("修改成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
