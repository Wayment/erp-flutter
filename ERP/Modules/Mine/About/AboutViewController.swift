//
//  AboutViewController.swift
//  ERP
//
//  Created by wyman on 2025/8/1.
//

import UIKit
import MarkhorKit

enum AboutViewType: CaseIterable {
    case agreement
    case privacy
    
    var title: String {
        switch self {
        case .agreement:
            return "用户协议"
        case .privacy:
            return "隐私协议"
        }
    }
}

class AboutViewController: BaseViewController {
    
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "launch_icon"))
        return view
    }()
    
    
    private var dataList: [AboutViewType] = AboutViewType.allCases
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength-32, height: 52)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 12
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: AboutViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        
        return collectionView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

}

private extension AboutViewController {
    
    func setupUI() {
        title = "关于我们"
        
        view.addSubview(iconView)
        view.addSubview(collectionView)
        iconView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+36)
            make.centerX.equalToSuperview()
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(iconView.snp.bottom).offset(36)
            make.left.bottom.right.equalToSuperview()
        }
    }
    
    func handleClickType(_ type: AboutViewType) {
        switch type {
        case .agreement:
            SceneManager.userAgreementPage()
        case .privacy:
            SceneManager.userPrivacyPage()
        }
    }
    
}


extension AboutViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: AboutViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.cellType = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        handleClickType(dataList[indexPath.item])
    }
}
