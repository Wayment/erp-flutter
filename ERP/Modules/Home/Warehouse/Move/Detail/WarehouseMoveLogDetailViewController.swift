//
//  WarehouseMoveLogDetailViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class WarehouseMoveLogDetailViewController: BaseViewController {
    
    private let moveId: Int
    private var moveDetail: WarehouseMoveRecordModel? {
        didSet {
            guard let moveDetail else { return }
            headerView?.model = moveDetail
            dataList = moveDetail.allMoveGoodsList
            collectionView.reloadData()
        }
    }
    
    private var dataList: [WarehouseMoveGoodsModel] = []
    
    private var headerView: WarehouseMoveLogDetailHeaderView?
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.rd.register(reusableCell: WarehouseMoveLogDetailViewCell.self)
        collectionView.rd.registerReusableSupplementaryView(ofKind: .header, viewType: WarehouseMoveLogDetailHeaderView.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: ScreenHelper.safeBottomMargin, right: 0)
        
        return collectionView
    }()
    
    init(moveId: Int) {
        self.moveId = moveId
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }

}

private extension WarehouseMoveLogDetailViewController {
    func setupUI() {
        title = "商品移库"
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.bottom.right.equalToSuperview()
        }
    }

    func setupBind() {
    
    }
    
    func loadData() {
        APIWarehouseMove.detail(moveId).subscribe {[weak self] detail in
            self?.moveDetail = detail
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleRevocate() {
        let message = "确认将所有商品移回起始仓库?\n已从目标仓库手动移库的商品将不会自动移回"
        ERPAlertController.showConfirm(title: "确定移回？",
                                       message: message, confirmHandler:  {[weak self] _ in
            self?.askRevocate()
        })
    }
    
    func askRevocate() {
        ToastManager.showLoading()
        APIWarehouseMove.revocate(moveId).subscribe {[weak self] _ in
            ToastManager.showSuccess("操作成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
}


extension WarehouseMoveLogDetailViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: WarehouseMoveLogDetailViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.moveItemModel = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: ScreenHelper.minLength-24, height: 88)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: ScreenHelper.minLength, height: 248 + 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let headerView: WarehouseMoveLogDetailHeaderView = collectionView.rd.dequeueReusableSupplementaryView(ofKind: .header, for: indexPath)
        headerView.model = moveDetail
        headerView.revocateBlock = {[weak self] in
            self?.handleRevocate()
        }
        self.headerView = headerView
        return headerView
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let item = dataList[indexPath.item]
        SceneManager.goodsDetail(item.erpProductId)
    }
}
