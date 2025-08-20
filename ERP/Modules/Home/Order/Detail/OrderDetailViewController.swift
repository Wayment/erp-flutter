//
//  OrderDetailViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit

class OrderDetailViewController: BaseViewController {
    
    private let orderId: Int
    private var orderDetail: OrderModel? {
        didSet {
            contentView.model = orderDetail
            bottomView.model = orderDetail
        }
    }
    
    private lazy var contentView: OrderDetailContentView = {
        let view = OrderDetailContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: OrderDetailBottomView = {
        let view = OrderDetailBottomView()
        return view
    }()
    
    init(orderId: Int) {
        self.orderId = orderId
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData()
    }

}

private extension OrderDetailViewController {
    func setupUI() {
        title = "销售单详情"
        view.addSubview(contentView)
        view.addSubview(bottomView)
        
        contentView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+56)
        }
        
    }

    func setupBind() {
        
        bottomView.cancleOrderRelay.subscribe(onNext: {[weak self] in
            self?.handleCancleOrder()
        }).disposed(by: rx.disposeBag)
        bottomView.cancleGoodsRelay.subscribe(onNext: {[weak self] in
            self?.handleCancleGoods()
        }).disposed(by: rx.disposeBag)
        
        bottomView.modifyRelay.subscribe(onNext: {[weak self] in
            self?.handleModify()
        }).disposed(by: rx.disposeBag)
        bottomView.printRelay.subscribe(onNext: {[weak self] in
            self?.handlePrint()
        }).disposed(by: rx.disposeBag)
        
        bottomView.logRecordRelay.subscribe(onNext: {[weak self] in
            self?.handleLogRecord()
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        APIOrder.detail(orderId: orderId).subscribe {[weak self] detail in
            self?.orderDetail = detail
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleCancleOrder() {
        ERPAlertController.showConfirm(title: "是否确定取消订单", confirmHandler:  {[weak self] _ in
            self?.askCancleOrder()
        })
    }
    
    func askCancleOrder() {
        guard let orderDetail else { return }
        ToastManager.showLoading()
        APIOrder.cancleOrder(orderDetail.erpOrderId).subscribe {[weak self] _ in
            ToastManager.showSuccess("取消订单成功")
            self?.loadData()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleCancleGoods() {
        guard let orderDetail else { return }
        let vc = OrderCancleViewController(orderModel: orderDetail)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleModify() {
        SceneManager.exprotGoods(orderModel: orderDetail)
    }

    func handleLogRecord() {
        guard let orderDetail else { return }
        let vc = OrderLogViewController(order: orderDetail)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handlePrint() {
        guard let orderDetail else { return }
        SceneManager.printOrder(orderDetail)
    }
    
}

