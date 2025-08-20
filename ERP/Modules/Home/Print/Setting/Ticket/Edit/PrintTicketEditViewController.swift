//
//  PrintTicketEditViewController.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit
import RxSwift

class PrintTicketEditViewController: BaseViewController {
    
    var ticketId: Int?
    var ticketDetail: PrintTicketModel?
    
    var changeTicketBlock: (() -> ())?
    
    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("删除", for: .normal)
        btn.setTitleColor(.t18, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.isHidden = ticketId == nil
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleDelete()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var contentView: PrintTicketEditContentView = {
        let view = PrintTicketEditContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = "保存"
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard isFirstDidAppear else { return }
        loadData()
    }

}

private extension PrintTicketEditViewController {
    func setupUI() {
        title = "编辑打印模版"
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: deleteButton)
        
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
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        APIPrint.tickerInit().subscribe {[weak self] configModel in
            self?.contentView.configModel = configModel
            self?.loadDetail()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadDetail() {
        guard let ticketId else { return }
        APIPrint.tickerDetail(ticketId).subscribe {[weak self] detail in
            self?.ticketDetail = detail
            self?.contentView.ticketDetail = detail
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        var body = contentView.getBody()
        if let ticketDetail {
            body.erpPrintTagId = ticketDetail.erpPrintTagId
            body.updateTime = ticketDetail.updateTime
            askUpdate(body)
        } else {
            askCreate(body)
        }
    }
    
    func askCreate(_ body: PrintTickerBody) {
        ToastManager.showLoading()
        APIPrint.createTicker(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("保存成功")
            self?.changeTicketBlock?()
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func askUpdate(_ body: PrintTickerBody) {
        ToastManager.showLoading()
        APIPrint.modifyTicker(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("保存成功")
            self?.changeTicketBlock?()
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleDelete() {
        guard let ticketId else { return }
        ERPAlertController.showConfirm(title: "是否确认删除当前模板？", confirmHandler:  { _ in
            self.askDelete(ticketId)
        })
    }
    
    func askDelete(_ ticketId: Int) {
        ToastManager.showLoading()
        APIPrint.deleteTicker(ticketId).subscribe {[weak self] _ in
            ToastManager.showSuccess("删除成功")
            self?.changeTicketBlock?()
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}
