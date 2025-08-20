//
//  OrderListViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class OrderListViewController: BaseViewController {
    
    private var isShouldAppearReloadData: Bool = true
    private lazy var filetrBody: OrderListFilterBody = {
        var body = OrderListFilterBody()
        body.salesTimeBegin = Date()
        body.salesTimeEnd = Date()
        return body
    }()
    
    private let panelHeight: CGFloat = 59+12

    private lazy var navigationBar: GoodsBookNavigationBar = {
        let view = GoodsBookNavigationBar()
        return view
    }()
    
    private lazy var panelView: OrderListPanelView = {
        let view = OrderListPanelView()
        view.isHidden = true
        return view
    }()
    
    private lazy var filterView: OrderListFilterView = {
        let view = OrderListFilterView()
        return view
    }()
    
    
    private var dataList: [OrderModel] = []
    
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
        collectionView.rd.register(reusableCell: OrderListViewCell.self)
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
        
        if UserManager.shared.permission.order.statistics {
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

}

private extension OrderListViewController {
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
        navigationBar.filterRelay.subscribe(onNext: {[weak self] in
            self?.handleFullFilter()
        }).disposed(by: rx.disposeBag)
        navigationBar.qrcodeScanRley.subscribe(onNext: {[weak self] in
            self?.handleQrCodeScan()
        }).disposed(by: rx.disposeBag)
        
        filterView.changeSalerTypeRelay.subscribe(onNext: {[weak self] type in
            self?.handleChangeSaleType(type)
        }).disposed(by: rx.disposeBag)
        filterView.changeTimeRelay.subscribe(onNext: {[weak self] (beginDate, endDate) in
            self?.handleChangeTime(beginDate, endDate: endDate)
        }).disposed(by: rx.disposeBag)

    }
    
    func handleSearch() {
        guard navigationBar.searchText != filetrBody.keyWord else { return }
        ToastManager.showLoading()
        collectionView.refreshHeader?.beginRefreshing()
    }
    
    func handleQrCodeScan() {
        SceneManager.qrCodeScanGoods { result in
//            SceneManager.goodsDetail(result.erpProductId)
        }
    }
    
    func loadData(isMore: Bool) {
        filetrBody.keyWord = navigationBar.searchText
        collectionView.updateAskPage(isMore: isMore)
        APIOrder.list(page: collectionView.askPage, filterBody: filetrBody).subscribe {[weak self] detail in
            ToastManager.hideLoading()
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: detail.rows)
            } else {
                self.dataList = detail.rows
                self.panelView.orderStatis = detail.orderStatis
            }
            self.collectionView.updateRefreshState(isMore: isMore, listSize: detail.rows.count)
            self.collectionView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }

    func handleChangeSaleType(_ type: OrderSalesType?) {
        filetrBody.salesType = type?.rawValue
        collectionView.refreshHeader?.beginRefreshing()
    }
    
    func handleChangeTime(_ beginDate: Date?, endDate: Date?) {
        filetrBody.salesTimeBegin = beginDate
        filetrBody.salesTimeEnd = endDate
        collectionView.refreshHeader?.beginRefreshing()
    }
    
    func handleFullFilter() {
        isShouldAppearReloadData = false
        OrderListFullFilterViewController.show(lastBody: filetrBody) {[weak self] changeBody in
            self?.filetrBody = changeBody
            self?.collectionView.refreshHeader?.beginRefreshing()
            
            var saleType: OrderSalesType?
            if let salesId = self?.filetrBody.salesType {
                saleType = OrderSalesType(rawValue: salesId)
            }
            self?.filterView.updateSaleType(saleType)
        } dismissBlock: { [weak self] in
            self?.isShouldAppearReloadData = true
        }
    }
}


extension OrderListViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: OrderListViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let model = dataList[indexPath.item]
        let itemHeight = OrderListViewCell.cellHeight(model)
        return CGSize(width: ScreenHelper.minLength-24, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        SceneManager.orderDetail(model.erpOrderId)
    }
    
}
