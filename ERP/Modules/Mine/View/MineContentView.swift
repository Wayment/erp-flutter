//
//  MineContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class MineContentView: UIView {
    
    let clickFeatureRelay = PublishRelay<MineFeatureType>()
    let clickLogoutRelay = PublishRelay<Void>()

    private lazy var backView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "mine_bg"))
        return view
    }()
    
    private lazy var headerView: MineHeaderView = {
        let view = MineHeaderView()
        return view
    }()
    
    private lazy var featureView: MineFeatureView = {
        let view = MineFeatureView()
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var logoutButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("退出登录", for: .normal)
        btn.setTitleColor(.ta9, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "mine_feature_logout"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 6)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.bind(to: clickLogoutRelay).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func updateUserInfo() {
        headerView.updateUserInfo()
        featureView.updateUserInfo()
    }
}

private extension MineContentView {
    
    func setupUI() {
        backgroundColor = .mainBackground
        addSubview(backView)
        backView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(311.scale)
        }
        
        addSubview(headerView)
        addSubview(featureView)
        addSubview(logoutButton)
        headerView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY+48)
        }
        featureView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom).offset(24)
            make.left.right.equalToSuperview().inset(16)
        }
        logoutButton.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(-40)
        }
    }
    
}
