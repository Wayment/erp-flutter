//
//  HomeGoodsView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class HomeGoodsView: UIView {
    
    let clickFeatureRelay = PublishRelay<HomeFeatureType>()
    
    private lazy var managerItemView: HomeGoodsItemView = {
        let view = HomeGoodsItemView(featureType: .goodsEditor)
        view.titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        view.iconView.snp.makeConstraints { make in
            make.right.equalTo(0)
            make.bottom.equalTo(-5)
        }
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var putItemView: HomeGoodsItemView = {
        let view = HomeGoodsItemView(featureType: .goodsImport)
        view.iconView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        view.titleLabel.snp.makeConstraints { make in
            make.left.equalTo(64)
            make.centerY.equalToSuperview()
        }
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var outItemView: HomeGoodsItemView = {
        let view = HomeGoodsItemView(featureType: .goodsExport)
        view.iconView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        view.titleLabel.snp.makeConstraints { make in
            make.left.equalTo(64)
            make.centerY.equalToSuperview()
        }
        view.clickFeatureRelay.bind(to: clickFeatureRelay).disposed(by: rx.disposeBag)
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        buildData()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func updateUserInfo() {
        buildData()
    }

}

private extension HomeGoodsView {
    
    func setupUI() {
        addSubview(managerItemView)
        addSubview(putItemView)
        addSubview(outItemView)
        
        managerItemView.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
        }
        putItemView.snp.makeConstraints { make in
            make.top.right.equalToSuperview()
            make.left.equalTo(managerItemView.snp.right).offset(12)
            make.width.equalTo(managerItemView.snp.width)
        }
        outItemView.snp.makeConstraints { make in
            make.right.bottom.equalToSuperview()
            make.top.equalTo(putItemView.snp.bottom).offset(12)
            make.height.equalTo(putItemView.snp.height)
            make.width.equalTo(putItemView.snp.width)
        }
    }
    
    func buildData() {
        managerItemView.isCustomEnable = false
        putItemView.isCustomEnable = false
        outItemView.isCustomEnable = false
        let home = UserManager.shared.permission.home
        if home.prodcutList {
            managerItemView.isCustomEnable = true
        }
        if home.prodcutAdd {
            putItemView.isCustomEnable = true
        }
        if home.orderAdd {
            outItemView.isCustomEnable = true
        }
    }
}


fileprivate class HomeGoodsItemView: UIView {
    
    let clickFeatureRelay = PublishRelay<HomeFeatureType>()
    
    let featureType: HomeFeatureType
    
    var isCustomEnable: Bool = false {
        didSet {
            if isCustomEnable {
                iconView.alpha = 1.0
                titleLabel.alpha = 1.0
            } else {
                iconView.alpha = 0.3
                titleLabel.alpha = 0.3
            }
        }
    }
    
    lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: featureType.iconName))
        return view
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11, text: featureType.title)
        return label
    }()
    
    init(featureType: HomeFeatureType) {
        self.featureType = featureType
        super.init(frame: .zero)
        backgroundColor = .hex(0xF5FAFF)
        layer.cornerRadius = 12
        addSubview(iconView)
        addSubview(titleLabel)
        
        mk.addTapGesture {[weak self] _ in
            guard let self else { return }
            guard self.isCustomEnable else { return }
            self.clickFeatureRelay.accept(self.featureType)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
}

