//
//  GoodsListViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit


class GoodsListViewController: BaseViewController {
    
    var isExecuteSearch: Bool = false
    
    private var filetrBody = GoodsListFilterBody()
    private var dataList: [GoodsModel] = []
    // 去重
    private var dataIdSet: Set<Int> = []

    private let panelHeight: CGFloat = 59+12
    
    private lazy var navigationBar: GoodsListNavigationBar = {
        let view = GoodsListNavigationBar()
        return view
    }()
    
    private lazy var panelView: GoodsListPanelView = {
        let view = GoodsListPanelView()
        view.isHidden = true
        return view
    }()
    
    private lazy var filterView: GoodsListFilterView = {
        let view = GoodsListFilterView()
        return view
    }()
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: GoodsListViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 0, bottom: ScreenHelper.safeBottomMargin+12, right: 0)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top

        
        return collectionView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        GoodsFilterDataManager.shared.loadData()
        
        if UserManager.shared.permission.product.statistics {
            panelView.isHidden = false
            panelView.snp.updateConstraints { make in
                make.top.equalTo(navigationBar.snp.bottom).offset(0)
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if isFirstDidAppear {
            collectionView.refreshHeader?.beginRefreshing()
        }
    }
    override func viewDidAppear(_ animated: Bool) {
         super.viewDidAppear(animated)
        if isExecuteSearch {
            isExecuteSearch = false
            navigationBar.becomeSearch()
        }
    }

}

private extension GoodsListViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(navigationBar)
        view.addSubview(panelView)
        view.addSubview(filterView)
        view.addSubview(collectionView)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        panelView.snp.makeConstraints { make in
            make.top.equalTo(navigationBar.snp.bottom).offset(-panelHeight)
            make.left.right.equalToSuperview()
            make.height.equalTo(panelHeight)
        }
        filterView.snp.makeConstraints { make in
            make.top.equalTo(panelView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(88)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(filterView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
    }

    func setupBind() {
        navigationBar.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.handleSearch()
        }).disposed(by: rx.disposeBag)
        
        navigationBar.qrcodeScanRley.subscribe(onNext: {[weak self] in
            self?.handleQrCodeScan()
        }).disposed(by: rx.disposeBag)
        
        navigationBar.batchRley.subscribe(onNext: {[weak self] in
            self?.handleBatch()
        }).disposed(by: rx.disposeBag)

        filterView.clickPartFilterRelay.subscribe(onNext: {[weak self] type in
            self?.handlePartFiler(type)
        }).disposed(by: rx.disposeBag)
        
        filterView.clickFullFilterRelay.subscribe(onNext: {[weak self] in
            self?.handleFullFilter()
        }).disposed(by: rx.disposeBag)
        
        filterView.changeRankRelay.subscribe(onNext: {[weak self] (orderByColumn, isAsc) in
            self?.handleChangeRank(orderByColumn, isAsc: isAsc)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleSearch() {
        guard navigationBar.searchText != filetrBody.keyWord else { return }
        ToastManager.showLoading()
        collectionView.refreshHeader?.beginRefreshing()
    }
    
    func handleQrCodeScan() {
        SceneManager.qrCodeScanGoods { result in
            SceneManager.goodsDetail(result.erpProductId)
        }
    }
    
    func handlePartFiler(_ type: GoodsListPartFilterType) {
        var topInset = ScreenHelper.navigationBarMaxY+88
        if !panelView.isHidden {
            topInset += panelHeight
        }
        GoodsListPartFilterViewController.showType(type,
                                                   lastBody: filetrBody,
                                                   topInset: topInset) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.collectionView.refreshHeader?.beginRefreshing()
        }
    }
    
    func handleFullFilter() {
        GoodsListFullFilterViewController.show(lastBody: filetrBody) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.collectionView.refreshHeader?.beginRefreshing()
        }
    }
    
    func handleChangeRank(_ orderByColumn: String?, isAsc: String?) {
        filetrBody.orderByColumn = orderByColumn
        filetrBody.isAsc = isAsc
        collectionView.refreshHeader?.beginRefreshing()
    }
    
    func handleBatch() {
        let typeList = GoodsBatchType.enableList
        let optionList = typeList.map({ $0.name })
        ERPAlertController.showOptionsSheet(title: "批量操作", optionList: optionList) {[weak self] index in
            DDLogDebug("index:\(index)")
            self?.handleBatchType(typeList[index])
        }
    }
    
    func handleBatchType(_ type: GoodsBatchType) {
        if type == .price {
            let vc = GoodsPriceBatchViewController()
            navigationController?.pushViewController(vc, animated: true)
        } else {
            let vc = GoodsBatchViewController(batchType: type)
            navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func loadData(isMore: Bool) {
        filetrBody.keyWord = navigationBar.searchText
        collectionView.updateAskPage(isMore: isMore)
        APIGoods.list(page: collectionView.askPage, filterBody: filetrBody).subscribe {[weak self] detail in
            ToastManager.hideLoading()
            guard let self = self else { return }
            if isMore {
                let filterList = detail.rows.filter({ !self.dataIdSet.contains($0.erpProductId) })
                self.dataIdSet.formUnion(filterList.map({ $0.erpProductId }))
                self.dataList.append(contentsOf: filterList)
            } else {
                self.dataIdSet = Set(detail.rows.map({ $0.erpProductId }))
                self.dataList = detail.rows
            }
            self.panelView.statisticsModel = detail.statistics
            self.collectionView.updateRefreshState(isMore: isMore, listSize: detail.rows.count)
            self.collectionView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
}


extension GoodsListViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsListViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: ScreenHelper.minLength-24, height: 137)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        SceneManager.goodsDetail(model.erpProductId)
    }
}
