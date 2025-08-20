//
//  HomeContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class HomeContentView: UIView {
    
    let qrcodeScanRley = PublishRelay<Void>()
    let clickFeatureRelay = PublishRelay<HomeFeatureType>()
    let clickSearchRelay = PublishRelay<Void>()

    private lazy var backView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "home_bg"))
        return view
    }()
    
    private lazy var navigationBar: HomeNavigationBar = {
        let view = HomeNavigationBar()
        view.qrcodeScanRley.bind(to: qrcodeScanRley).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var searchView: HomeSearchView = {
        let view = HomeSearchView()
        view.mk.addTapGesture {[weak self] _ in
            self?.clickSearchRelay.accept(Void())
        }
        return view
    }()
    
    private lazy var goodsView: HomeGoodsView = {
        let view = HomeGoodsView()
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var featureView: HomeFeatureView = {
        let view = HomeFeatureView()
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func updateUserInfo() {
        navigationBar.updateUserInfo()
        goodsView.updateUserInfo()
        featureView.updateUserInfo()
    }
}

private extension HomeContentView {
    
    func setupUI() {
        backgroundColor = .mainBackground
        addSubview(backView)
        backView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(465.scale)
        }
        addSubview(navigationBar)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        addSubview(searchView)
        addSubview(goodsView)
        addSubview(featureView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+28)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(48)
        }
        goodsView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom).offset(20)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(156)
        }
        featureView.snp.makeConstraints { make in
            make.top.equalTo(goodsView.snp.bottom).offset(24)
            make.left.right.equalToSuperview().inset(16)
            make.bottom.equalTo(-12)
        }
    }
    
}

