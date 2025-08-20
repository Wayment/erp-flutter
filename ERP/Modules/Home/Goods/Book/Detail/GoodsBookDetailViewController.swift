//
//  GoodsBookDetailViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class GoodsBookDetailViewController: BaseViewController {
    
    private let reservationId: Int
    
    private var detail: ReservationModel?
    
    private lazy var contentView: GoodsBookDetailContentView = {
        let view = GoodsBookDetailContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: GoodsBookDetailBottomView = {
        let view = GoodsBookDetailBottomView()
        view.isHidden = true
        return view
    }()
    
    init(reservationId: Int) {
        self.reservationId = reservationId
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
        loadDetail()
    }

}

private extension GoodsBookDetailViewController {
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
            make.height.equalTo(ScreenHelper.safeBottomMargin+56)
        }
    }

    func setupBind() {
        bottomView.modifyRelay.subscribe(onNext: {[weak self] in
            self?.handleChange()
        }).disposed(by: rx.disposeBag)
        bottomView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.handleCancle()
        }).disposed(by: rx.disposeBag)
        bottomView.confimRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func loadDetail() {
        APIReservation.detail(reservationId).subscribe {[weak self] detail in
            self?.detail = detail
            self?.contentView.reservationDetail = detail
            self?.loadGoodsDetail(detail.erpProductId)
            self?.bottomView.isHidden = detail.status == .done
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadGoodsDetail(_ goodsId: Int) {
        APIGoods.readDetail(goodsId).subscribe {[weak self] goods in
            self?.contentView.selectedGoods = goods
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleChange() {
        let vc = GoodsBookCreateViewController()
        vc.reservationId = reservationId
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleCancle() {
        ERPAlertController.showConfirm(title: "是否确认取消预订？", confirmHandler:  {[weak self] _ in
            self?.askCancle()
        })
    }

    func handleConfirm() {
        SceneManager.exprotGoods(reserveModel: detail)
    }
    
    func askCancle() {
        APIReservation.delete(reservationId).subscribe {[weak self] _ in
            ToastManager.showText("已取消")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
