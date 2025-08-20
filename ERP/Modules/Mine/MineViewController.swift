//
//  MineViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

class MineViewController: BaseViewController {
    
    private lazy var contentView: MineContentView = {
        let view = MineContentView()
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        APIUser.userInfo().subscribe(onSuccess: {[weak self] info in
            self?.contentView.updateUserInfo()
        }).disposed(by: rx.disposeBag)
    }

}

private extension MineViewController {
    
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func setupBind() {
        contentView.clickFeatureRelay.subscribe(onNext: {[weak self] featureType in
            self?.handleClickFeature(featureType)
        }).disposed(by: rx.disposeBag)
        contentView.clickLogoutRelay.subscribe(onNext: {[weak self] in
            self?.handleLogout()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleClickFeature(_ featureType: MineFeatureType) {
        DDLogDebug("click featureType:\(featureType.title)")
        switch featureType {
        case .role:
            toRolePage()
        case .staff:
            toStaffPage()
        case .password:
            toModifyPassword()
        case .about:
            toAboutPage()
        }
    }
    
    func handleLogout() {
        ERPAlertController.showConfirm(title: "是否确定退出登录？", confirmHandler:  { _ in
            UserManager.shared.logout()
            NotificationCenter.default.post(name: .erp.reloadKeyScene, object: nil)
        })
    }
    
    func toRolePage() {
        let vc = RoleViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toStaffPage() {
        let vc = StaffViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toModifyPassword() {
        let vc = ModifyPasswordViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toAboutPage() {
        let vc = AboutViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
