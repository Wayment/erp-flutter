//
//  WarehouseMoveConfirmViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit

class WarehouseMoveConfirmViewController: BaseViewController {
    
    var dataList: [GoodsModel] = [] {
        didSet {
            collectionView.reloadData()
            bottomView.goodsCount = dataList.count
        }
    }
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength-24, height: 88)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 12, right: 0)
        collectionView.rd.register(reusableCell: WarehouseMoveConfirmGoodsViewCell.self)
        collectionView.rd.registerReusableSupplementaryView(ofKind: .header, viewType: WarehouseMoveConfirmHeaderView.self)
        
        return collectionView
    }()
    
    private var headerView: WarehouseMoveConfirmHeaderView?
    
    private lazy var bottomView: WarehouseMoveConfirmBottomView = {
        let view = WarehouseMoveConfirmBottomView()
        view.goodsCount = 0
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension WarehouseMoveConfirmViewController {
    func setupUI() {
        title = "填写入库信息"
        erp.isDisabledInteractivePop = true
        view.addSubview(collectionView)
        view.addSubview(bottomView)
        collectionView.snp.makeConstraints { make in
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
        bottomView.confirmNextRelay.subscribe(onNext: {[weak self] in
            self?.handelConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handelConfirm() {
        guard dataList.count > 0 else {
            ToastManager.showText("请先添加商品")
            return
        }
        guard let targetWarehouse = headerView?.selectedWarehouse else {
            ToastManager.showText("请选择移入仓库")
            return
        }
        let goodsIds = dataList.map({ $0.erpProductId }).map(String.init).joined(separator: ",")
        ToastManager.showLoading()
        APIWarehouseMove.create(productIds: goodsIds, warehouseId: targetWarehouse.erpWarehouseId).subscribe {[weak self] _ in
            ToastManager.showSuccess("移库成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleAddGoods() {
        let vc = GoodsExportAddSheetController()
        vc.customBottomShow()
        vc.confirmAddFromScanBlock = {[weak self] isScan in
            if isScan {
                self?.addGoodsFromScan()
            } else {
                self?.addGoodsFromList()
            }
        }
    }
    
    func addGoodsFromList() {
        let ids = dataList.map({ $0.erpProductId })
        SceneManager.multiChoiceGoods(defaultIds: ids, isOnlyOn: true, limitPageSize: 300) { goodsList in
            let lastIdsSet = Set(ids)
            let newList = goodsList.filter({ !lastIdsSet.contains($0.erpProductId) })
            self.dataList.insert(contentsOf: newList, at: 0)
        }
    }
    
    func addGoodsFromScan() {
        let ids = dataList.map({ $0.erpProductId })
        var currentIdsSet = Set(ids)
        SceneManager.qrCodeScanGoods(isKeep: true) { goods in
            if !currentIdsSet.contains(goods.erpProductId) {
                currentIdsSet.insert(goods.erpProductId)
                self.dataList.insert(goods, at: 0)
            }
        }
    }

    func handleDeleteGoods(_ indexPath: IndexPath) {
        self.dataList.remove(at: indexPath.item)
    }
}


extension WarehouseMoveConfirmViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: WarehouseMoveConfirmGoodsViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.delete = {[weak self] _ in
            self?.handleDeleteGoods(indexPath)
        }
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForHeaderInSection section: Int) -> CGSize {
        return CGSize(width: ScreenHelper.minLength, height: 366)
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let headerView: WarehouseMoveConfirmHeaderView = collectionView.rd.dequeueReusableSupplementaryView(ofKind: .header, for: indexPath)
        headerView.totalCount = dataList.count
        headerView.addGoodsBlock = {[weak self] in
            self?.handleAddGoods()
        }
        headerView.qrAddGoodsBlock = {[weak self] in
            self?.addGoodsFromScan()
        }
        headerView.listAddGoodsBlock = {[weak self] in
            self?.addGoodsFromList()
        }
        self.headerView = headerView
        return headerView
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
