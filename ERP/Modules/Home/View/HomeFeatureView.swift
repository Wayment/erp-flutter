//
//  HomeFeatureView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class HomeFeatureView: UIView {
    
    let clickFeatureRelay = PublishRelay<HomeFeatureType>()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11, text: "功能业务")
        return label
    }()
    private lazy var tipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .ta9, text: "便捷、高效的工作模式")
        return label
    }()
    
    
    private var dataList: [HomeFeatureType] = []
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        let itemWidth = floor((ScreenHelper.minLength-32)/3)
        flowLayout.itemSize = CGSize(width: itemWidth, height: 72)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: HomeFeatureViewCell.self)
        
        return collectionView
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

private extension HomeFeatureView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 12
        
        addSubview(titleLabel)
        addSubview(tipLabel)
        addSubview(collectionView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(20)
        }
        tipLabel.snp.makeConstraints { make in
            make.bottom.equalTo(titleLabel)
            make.left.equalTo(titleLabel.snp.right).offset(8)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(6)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-8)
        }
    }
    
    func buildData() {
        dataList = []
        let home = UserManager.shared.permission.home
        if home.productMove {
            dataList.append(.specMove)
        }
        if home.log {
            dataList.append(.changeLog)
        }
        if home.stocktaking {
            dataList.append(.specStatic)
        }
        if home.warehouseList {
            dataList.append(.specEditor)
        }
        if home.print {
            dataList.append(.printSetting)
        }
        if home.reservation {
            dataList.append(.goodsBook)
        }
        if home.order {
            dataList.append(.exportLog)
        }
        
        collectionView.reloadData()
    }
}

extension HomeFeatureView: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: HomeFeatureViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.featureType = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        clickFeatureRelay.accept(dataList[indexPath.item])
    }
}


fileprivate class HomeFeatureViewCell: UICollectionViewCell, Reusable {
    
    var featureType: HomeFeatureType = .changeLog {
        didSet {
            titleLabel.text = featureType.title
            iconView.image = UIImage(named: featureType.iconName)
        }
    }
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .hex(0x2C598F))
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        contentView.addSubview(iconView)
        contentView.addSubview(titleLabel)
        
        iconView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(16)
            make.width.height.equalTo(34)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(iconView.snp.bottom).offset(6)
        }
    }
}

