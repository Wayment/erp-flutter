//
//  GoodsBatchViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit

enum GoodsBatchType: Int, CaseIterable {
    case puton
    case putoff
    case lock
    case unlock
    case price
    
    var name: String {
        switch self {
        case .puton:    return "商品上架"
        case .putoff:   return "取消上架"
        case .lock:     return "库存锁定"
        case .unlock:   return "库存解锁"
        case .price:    return "批量改价"
        }
    }
    
    static var enableList: [GoodsBatchType] {
        var list: [GoodsBatchType] = []
        let product = UserManager.shared.permission.product
        if product.puton { list.append(.puton) }
        if product.putoff { list.append(.putoff) }
        if product.lock { list.append(.lock) }
        if product.unlock { list.append(.unlock) }
        if product.priceEdit { list.append(.price) }
        return list
    }
}

class GoodsBatchViewController: BaseViewController {
    
    var batchType: GoodsBatchType
    
    private var filetrBody = GoodsListFilterBody()
    private var dataList: [GoodsModel] = []
    private var grandModel: GoodsListGrandModel = GoodsListGrandModel()
    
    private var selectedGoodsIds: Set<Int> = []
    
    private lazy var navigationBar: GoodsListNavigationBar = {
        let view = GoodsListNavigationBar()
        view.isHiddenBatch = true
        return view
    }()
    
    private lazy var headerView: GoodsBatchHeaderView = {
        let view = GoodsBatchHeaderView()
        view.bathcType = batchType
        view.count = 0
        return view
    }()
    
    private lazy var bottomView: GoodsBatchBottomView = {
        let view = GoodsBatchBottomView()
        return view
    }()
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength, height: 88)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.rd.register(reusableCell: GoodsSelectViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: 12, right: 0)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top
        
        return collectionView
    }()
    
    init(batchType: GoodsBatchType) {
        self.batchType = batchType
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        GoodsFilterDataManager.shared.loadData()
        loadData(isMore: false)
    }

}

private extension GoodsBatchViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(navigationBar)
        view.addSubview(headerView)
        view.addSubview(bottomView)
        view.addSubview(collectionView)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        headerView.snp.makeConstraints { make in
            make.top.equalTo(navigationBar.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(88)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }

    func setupBind() {
        navigationBar.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.handleSearch(text)
        }).disposed(by: rx.disposeBag)
        
        headerView.clickPartFilterRelay.subscribe(onNext: {[weak self] type in
            self?.handlePartFiler(type)
        }).disposed(by: rx.disposeBag)
        
        headerView.clickFullFilterRelay.subscribe(onNext: {[weak self] in
            self?.handleFullFilter()
        }).disposed(by: rx.disposeBag)
        
        headerView.changeRankRelay.subscribe(onNext: {[weak self] (orderByColumn, isAsc) in
            self?.handleChangeRank(orderByColumn, isAsc: isAsc)
        }).disposed(by: rx.disposeBag)
        
        bottomView.selectedAllRelay.subscribe(onNext: {[weak self] isSelcted in
            self?.handleSelecteAll(isSelcted)
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        
        bottomView.alreadyRelay.subscribe(onNext: {[weak self] in
            self?.handleAleadySelect()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleSearch(_ text: String?) {
        filetrBody.keyWord = text
        ToastManager.showLoading()
        loadData(isMore: false)
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIGoods.batchList(page: collectionView.askPage,
                           bathType: batchType,
                           filterBody: filetrBody).subscribe {[weak self] detail in
            ToastManager.hideLoading()
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: detail.rows)
            } else {
                self.grandModel = detail
                self.headerView.count = detail.total
                self.dataList = detail.rows
            }
            self.collectionView.updateRefreshState(isMore: isMore, listSize: detail.rows.count)
            self.collectionView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleSelecteAll(_ isSelcted: Bool) {
        if isSelcted {
            selectedGoodsIds = Set(dataList.map({ $0.erpProductId }))
        } else {
            selectedGoodsIds.removeAll()
        }
        collectionView.reloadData()
    }
    
    func handlePartFiler(_ type: GoodsListPartFilterType) {
        let topInset: CGFloat = ScreenHelper.navigationBarMaxY + 44
        GoodsListPartFilterViewController.showType(type,
                                                   lastBody: filetrBody,
                                                   topInset: topInset) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.loadData(isMore: false)
        }
    }
    
    func handleFullFilter() {
        let vc = GoodsListFullFilterViewController.show(lastBody: filetrBody) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.loadData(isMore: false)
        }
        if batchType == .puton || batchType == .putoff {
            vc.isHiddenStatus = true
        }
    }
    
    func handleChangeRank(_ orderByColumn: String?, isAsc: String?) {
        filetrBody.orderByColumn = orderByColumn
        filetrBody.isAsc = isAsc
        loadData(isMore: false)
    }
    
    func handleAleadySelect() {
        filetrBody = GoodsListFilterBody()
        loadData(isMore: false)
    }
    
    func handleConfirm() {
        guard selectedGoodsIds.count > 0 else { return }
        let itemList = selectedGoodsIds.map({ GoodsBatchItemBody(erpProductId: $0) })
        ToastManager.showLoading()
        APIGoods.batchStatus(batchType, itemList: itemList).subscribe {[weak self] _  in
            ToastManager.showSuccess("操作成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}


extension GoodsBatchViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsSelectViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.isCustomSelected = selectedGoodsIds.contains(model.erpProductId)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        if selectedGoodsIds.contains(model.erpProductId) {
            selectedGoodsIds.remove(model.erpProductId)
        } else {
            selectedGoodsIds.insert(model.erpProductId)
        }
        bottomView.isAllSelectd = selectedGoodsIds.count == dataList.count
        collectionView.reloadData()
    }
}
