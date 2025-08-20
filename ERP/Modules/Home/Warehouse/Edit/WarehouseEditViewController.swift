//
//  WarehouseEditViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit
import RxSwift

class WarehouseEditViewController: BaseViewController {
    
    var editId: Int?
    private var editDetail: WarehouseModel?
    
    var isEditMode: Bool {
        return editId != nil
    }
    
    private lazy var contentView: WarehouseEditContentView = {
        let view = WarehouseEditContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = isEditMode ? "保存" : "保存并创建"
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        if let editId {
            loadDetial(editId)
        } else {
            loadData()
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
}

private extension WarehouseEditViewController {
    func setupUI() {
        title = isEditMode ? "编辑仓库" : "创建仓库"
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
        bottomView.confirmRelay.subscribe {[weak self] _ in
            self?.handleConfirm()
        }.disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        let deptSignal = APICommonData.deptList()
        let dictSignal = APIWarehouse.dictData()
        
        Single.zip(deptSignal, dictSignal).subscribe {[weak self] (deptList, dictData) in
            self?.contentView.deptList = deptList
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
        
    }
    
    func loadDetial(_ id: Int) {
        let detailSignal = APIWarehouse.detail(id)
        let deptSignal = APICommonData.deptList()
        let dictSignal = APIWarehouse.dictData()
        
        Single.zip(detailSignal, deptSignal, dictSignal).subscribe {[weak self] (detail, deptList, dictData) in
            self?.editDetail = detail
            self?.contentView.editDetail = detail
            self?.contentView.deptList = deptList
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        guard var body = contentView.getAskBody() else { return }
        DDLogDebug("body:\(body)")
        if let editId {
            guard let editDetail else { return }
            body.erpWarehouseId = editId
            body.updateTime = editDetail.updateTime
            updateWarehouse(body)
        } else {
            createWarehouse(body)
        }

    }
    
    func createWarehouse(_ body: WarehouseBody) {
        ToastManager.showLoading()
        APIWarehouse.create(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("创建成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func updateWarehouse(_ body: WarehouseBody) {
        ToastManager.showLoading()
        APIWarehouse.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("保存成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}
