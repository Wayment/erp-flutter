//
//  MineFeatureView.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxRelay

class MineFeatureView: UIView {
    
    let clickFeatureRelay = PublishRelay<MineFeatureType>()
    
    private var dataList: [MineFeatureType] = [.password]
    
    private let itemHeight: CGFloat = 52
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: MineFeatureViewCell.self)
        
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

private extension MineFeatureView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 12
        addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 4, left: 0, bottom: 4, right: 0))
            make.height.equalTo(itemHeight)
        }
    }
    
    func buildData() {
        dataList = [.password, .about]
        if UserManager.shared.permission.mine.staff {
            dataList.insert(.staff, at: 0)
        }
        if UserManager.shared.permission.mine.role {
            dataList.insert(.role, at: 0)
        }
        collectionView.snp.updateConstraints { make in
            make.height.equalTo(itemHeight*dataList.count.cgFloat)
        }
        collectionView.reloadData()
    }
}


extension MineFeatureView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: MineFeatureViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.featureType = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        clickFeatureRelay.accept(dataList[indexPath.item])
    }
}

fileprivate class MineFeatureViewCell: UICollectionViewCell, Reusable {
    
    var featureType: MineFeatureType = .role {
        didSet {
            iconView.image = UIImage(named: featureType.iconName)
            titleLabel.text = featureType.title
        }
    }
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    private lazy var arrowView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "common_cell_arrow"))
        view.contentMode = .scaleAspectFit
        return view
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
        contentView.addSubview(arrowView)
        
        iconView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(48)
        }
        arrowView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}

