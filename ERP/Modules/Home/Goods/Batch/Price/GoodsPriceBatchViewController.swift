//
//  GoodsPriceBatchViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit

class GoodsPriceBatchViewController: BaseViewController {
    
    private var filetrBody = GoodsListFilterBody()
    private var dataList: [GoodsModel] = []
    private var grandModel: GoodsListGrandModel = GoodsListGrandModel()
    
    private var selectedGoodsIds: Set<Int> = []
    
    private lazy var navigationBar: GoodsListNavigationBar = {
        let view = GoodsListNavigationBar()
        view.isHiddenBatch = true
        return view
    }()
    
    private lazy var headerView: GoodsPriceBatchHeaderView = {
        let view = GoodsPriceBatchHeaderView()
        return view
    }()

    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength-24, height: 184)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.rd.register(reusableCell: GoodsPriceBatchViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        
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
        loadData(isMore: false)
    }

}

private extension GoodsPriceBatchViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(navigationBar)
        view.addSubview(headerView)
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
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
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

    }
    
    func handleSearch(_ text: String?) {
        filetrBody.keyWord = text
        loadData(isMore: false)
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIGoods.batchList(page: collectionView.askPage,
                           bathType: .price,
                           filterBody: filetrBody).subscribe {[weak self] detail in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: detail.rows)
            } else {
                self.grandModel = detail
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
        GoodsListFullFilterViewController.show(lastBody: filetrBody) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.loadData(isMore: false)
        }
    }
    
    func handleChangeRank(_ orderByColumn: String?, isAsc: String?) {
        filetrBody.orderByColumn = orderByColumn
        filetrBody.isAsc = isAsc
        loadData(isMore: false)
    }
    
    func handlePriceChange(_ model: GoodsModel, type: GoodsPriceType, price: String) {
        APIGoods.modifyPrice(model.erpProductId, type: type, price: price).subscribe { _ in
            ToastManager.showText("修改成功")
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}


extension GoodsPriceBatchViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsPriceBatchViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.priceChangeBlock = {[weak self] (type, price) in
            self?.handlePriceChange(model, type: type, price: price)
        }
        return cell
    }

}
