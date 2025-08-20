//
//  GoodsBookCreateViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsBookCreateViewController: BaseViewController {
    
    var goodsDetail: GoodsModel?
    /// 有值代表编辑
    var reservationId: Int?
    private var reservationDetail: ReservationModel?
    
    private lazy var contentView: GoodsBookCreateContentView = {
        let view = GoodsBookCreateContentView(frame: ScreenHelper.bounds)
        view.selectedGoods = goodsDetail
        view.reservationDetail = reservationDetail
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = reservationId == nil ? "保存并创建" : "保存"
        view.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadReservationData()
    }

}

private extension GoodsBookCreateViewController {
    func setupUI() {
        title = "商品预定"
        
        view.addSubview(contentView)
        view.addSubview(bottomView)
        contentView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
    
    }
    
    func loadReservationData() {
        guard let reservationId else { return }
        APIReservation.detail(reservationId).subscribe {[weak self] detail in
            self?.reservationDetail = detail
            self?.contentView.reservationDetail = detail
            self?.loadGoodsDetail(detail.erpProductId)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadGoodsDetail(_ goodsId: Int) {
        guard let reservationDetail else { return }
        APIGoods.readDetail(reservationDetail.erpProductId).subscribe {[weak self] goodsDetail in
            self?.contentView.selectedGoods = goodsDetail
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        guard var body = contentView.getAskBody() else { return }
        if let reservationDetail {
            body.erpReservationId = reservationDetail.erpReservationId
            body.updateTime = reservationDetail.updateTime
            askUpdate(body)
        } else {
            askCreate(body)
        }
    }
    
    func askCreate(_ body: ReservationBody) {
        ToastManager.showLoading()
        APIReservation.create(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("创建成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func askUpdate(_ body: ReservationBody) {
        ToastManager.showLoading()
        APIReservation.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("修改成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
