//
//  OrderCancleViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/14.
//

import UIKit
import MarkhorKit

class OrderCancleViewController: BaseViewController {
    
    private let orderModel: OrderModel
    
    private lazy var contentView: OrderCancleContentView = {
        let view = OrderCancleContentView(frame: ScreenHelper.bounds)
        return view
    }()

    
    private lazy var bottomView: OrderCancleBottomView = {
        let view = OrderCancleBottomView()
        view.totalCount = orderModel.erpOrderLineList.filter({ $0.status == .complte }).count
        return view
    }()
    
    init(orderModel: OrderModel) {
        self.orderModel = orderModel
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        contentView.model = orderModel
    }

}

private extension OrderCancleViewController {
    func setupUI() {
        title = "取消订单"
        
        view.addSubview(contentView)
        view.addSubview(bottomView)
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        contentView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }

    func setupBind() {
        contentView.changeSelectRelay.subscribe(onNext: {[weak self] (count) in
            self?.bottomView.selectedCount = count
        }).disposed(by: rx.disposeBag)
        
        bottomView.selectedAllRelay.subscribe(onNext: {[weak self] isSelected in
            self?.contentView.selectAll(isSelected)
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmNextRelay.subscribe(onNext: {[weak self] _ in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        let goodsIds = contentView.selectedGoodsIds
        guard goodsIds.count > 0 else {
            ToastManager.showText("请先选择商品")
            return
        }
        ToastManager.showLoading()
        APIOrder.cancleGoods(goodsIds, orderId: orderModel.erpOrderId).subscribe {[weak self] _ in
            ToastManager.showSuccess("取消成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
        
    }
}


