//
//  GoodsImportViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import SwiftyUserDefaults

class GoodsImportViewController: BaseViewController {
    
    /// 有值表示编辑
    var goodsId: Int?
    /// 复制
    var copyDetail: GoodsModel? {
        didSet {
            contentView.editDetail = copyDetail
            contentView.updateWithCopy()
        }
    }
    /// 草稿
    var draft: GoodsDraftModel? {
        didSet {
            contentView.draft = draft
        }
    }
    /// 编辑详情
    private var editDetail: GoodsModel? {
        didSet {
            contentView.editDetail = editDetail
        }
    }
    
    private lazy var contentView: GoodsImportContentView = {
        let view = GoodsImportContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        if goodsId != nil {
            let view = BottomToolsView(toolsType: .singeConfirm)
            view.confirmTitle = "立即保存"
            return view
        } else {
            let view = BottomToolsView(toolsType: .doubleConfirm)
            view.cancleTitle = "暂不上架"
            view.confirmTitle = "立即上架"
            return view
        }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }
    
    override func handleNavigationBack() {
        let draft = contentView.getDraft()
        if draft.isToastSave {
            ERPAlertController.showConfirm(title: "是否保存草稿",
                                           message: "如果保存草稿，下次入库时，会自动加载草稿",
                                           cancleText: "不保存并退出",
                                           confirmText: "保存") { _ in
                self.navigationController?.popViewController(animated: true)
            } confirmHandler: { _ in
                self.handleSaveDraft(draft)
                self.navigationController?.popViewController(animated: true)
            }
        } else {
            self.navigationController?.popViewController(animated: true)
        }
    }
    
    func handleSaveDraft(_ body: GoodsDraftModel) {
        GoodsDraftModel.saveDraft(body)
        super.handleNavigationBack()
    }
    
    static func createGoodsImprt() {
        func toCreateImport(_ draft: GoodsDraftModel?) {
            guard let navigationVC = UIViewController.mk.currentNavigation() else { return }
            let vc = GoodsImportViewController()
            vc.draft = draft
            navigationVC.pushViewController(vc, animated: true)
        }
        guard let draft = GoodsDraftModel.getDraft() else {
            toCreateImport(nil)
            return
        }
        ERPAlertController.showConfirm(title: "提示",
                                        message: "是否使用上次保存的草稿内容？\n(不使用自动删除)",
                                        cancleText: "不使用",
                                       confirmText: "使用", cancleHandler: { _ in
            GoodsDraftModel.saveDraft(nil)
            toCreateImport(nil)
        }, confirmHandler:  { _ in
            toCreateImport(draft)
        })
    }

}

private extension GoodsImportViewController {
    func setupUI() {
        title = "商品入库"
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
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm(isPutaway: true)
        }).disposed(by: rx.disposeBag)
        bottomView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm(isPutaway: false)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleConfirm(isPutaway: Bool) {
        var body = contentView.getBody()
        
        guard (body.erpProductImageList?.filter({ $0.type == .image }).count ?? 0) > 0 else {
            ToastManager.showText("请添加商品图片")
            return
        }
        guard (body.productName?.count ?? 0) > 0 else {
            ToastManager.showText("请输入商品名称")
            return
        }
        guard body.erpBrandId != nil else {
            ToastManager.showText("请选择商品品牌")
            return
        }
        guard body.erpCategoryId != nil else {
            ToastManager.showText("请选择商品品类")
            return
        }
        guard (body.productSource?.count ?? 0) > 0 else {
            ToastManager.showText("请选择商品来源")
            return
        }
        guard (body.costPrice?.count ?? 0) > 0 else {
            ToastManager.showText("请输入成本价")
            return
        }
        guard body.erpWarehouseId != nil else {
            ToastManager.showText("请选择存放仓库")
            return
        }
        guard body.recyclerIds != nil else {
            ToastManager.showText("请选择回收员")
            return
        }
        guard (body.storeProductCode?.count ?? 0) > 0 else {
            ToastManager.showText("请输入店铺货编")
            return
        }
        
        body.status = isPutaway ? GoodsModelStatus.puton.rawValue : GoodsModelStatus.wait.rawValue
        DDLogDebug("body:\(body)")
        if let goodsId, let editDetail {
            body.erpProductId = goodsId
            body.updateTime = editDetail.updateTime
            handleEdit(body)
        } else {
            handleCreate(body)
        }

    }
    
    func handleCreate(_ body: GoodsBody) {
        ToastManager.showLoading()
        APIGoods.create(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("入库成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleEdit(_ body: GoodsBody) {
        ToastManager.showLoading()
        APIGoods.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("保存成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        APIGoods.dictData().subscribe {[weak self] _ in
            self?.tryLoadEditDetail()
        }.disposed(by: rx.disposeBag)
    }
    
    func tryLoadEditDetail() {
        guard let goodsId else { return }
        APIGoods.editDetail(goodsId).subscribe {[weak self] detail in
            self?.editDetail = detail
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}
