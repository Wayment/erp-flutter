//
//  StaffEditViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxSwift

class StaffEditViewController: BaseViewController {
    
    /// 有值表示编辑
    var staffId: Int?
    private var staffInfo: UserInfoModel?
    
    private lazy var contentView: StaffEditContentView = {
        let view = StaffEditContentView(frame: ScreenHelper.bounds)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        view.isHidden = true
        return view
    }()
    
    private lazy var blockButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("已冻结", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleBlockUser()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        if staffId == nil {
            loadConfigData()
        } else {
            loadStaffInfo()
        }
        
        if UserManager.shared.permission.staff.edit || UserManager.shared.permission.staff.add {
            navigationItem.rightBarButtonItem = UIBarButtonItem(customView: blockButton)
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }

}

private extension StaffEditViewController {
    func setupUI() {
        title = "员工编辑/新增"
        view.addSubview(contentView)
        view.addSubview(bottomView)
        contentView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
        bottomView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalTo(ScreenHelper.safeBottomMargin+68)
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        
        bottomView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.navigationController?.popViewController(animated: true)
        }).disposed(by: rx.disposeBag)
        
    }
    
    func loadConfigData() {
        APIStaff.postRoleDeptData().subscribe {[weak self] postList, roleList, deptTree in
            self?.contentView.setupData(postList: postList, roleList: roleList, deptTree: deptTree, originInfo: nil)
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
        
    }
    
    func loadStaffInfo() {
        guard let staffId else { return }
        
        let configDataSignal = APIStaff.postRoleDeptData()
        let detailSignal = APIStaff.detail(userId: staffId)
        
        Single.zip(configDataSignal, detailSignal).subscribe {[weak self] configData, detail in
            let (postList, roleList, deptTree) = configData
            self?.contentView.setupData(postList: postList, roleList: roleList, deptTree: deptTree, originInfo: detail)
            self?.staffInfo = detail
            self?.updateBlockButton()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
 
    }
    
    func updateBlockButton() {
        guard let staffInfo else { return }
        blockButton.isHidden = false
        let title = staffInfo.isBlock ? "已冻结" : "冻结"
        blockButton.setTitle(title, for: .normal)
    }
    
    func handleBlockUser() {
        guard let staffInfo else { return }
        let title = staffInfo.isBlock ? "是否确定解冻用户？" : "是否确定冻结用户？"
        ERPAlertController.showConfirm(title: title, confirmHandler:  { _ in
            self.doBlockUser(staffInfo.userId, isBlock: !staffInfo.isBlock)
        })
    }
    
    func doBlockUser(_ userId: Int, isBlock: Bool) {
        APIStaff.blockUser(userId, isBlock: isBlock).subscribe {[weak self] _ in
            self?.staffInfo?.status = isBlock ? "1" : "0"
            self?.updateBlockButton()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleConfirm() {
        guard var body = contentView.getStaffBody() else {
            return
        }
        guard let staffInfo else { return }
        DDLogDebug("body:\(body)")
        if let staffId {
            body.userId = staffId
            body.updateTime = staffInfo.updateTime
            updateStaff(body: body)
        } else {
            createStaff(body: body)
        }
    }
    
    func createStaff(body: StaffBody) {
        ToastManager.showLoading()
        APIStaff.createStaff(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("创建成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func updateStaff(body: StaffBody) {
        ToastManager.showLoading()
        APIStaff.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("修改成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}
