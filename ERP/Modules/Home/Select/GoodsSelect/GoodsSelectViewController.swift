//
//  GoodsSelectViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit

typealias SingleChoiceGoodsCompletion = ((_ goods: GoodsModel) -> ())
typealias MultiChoiceGoodsCompletion = ((_ goodsList: [GoodsModel]) -> ())

class GoodsSelectViewController: BaseViewController {
    
    var singleChoiceGoodsCompletion: SingleChoiceGoodsCompletion?
    var multiChoiceGoodsCompletion: MultiChoiceGoodsCompletion?
    var isMulti: Bool = false
    var selectedGoodsIds: Set<Int> = []

    var filetrBody = GoodsListFilterBody()
    private var dataList: [GoodsModel] = []
    /// 记录已选择过的商品
    private var selectedHistoryList: [GoodsModel] = []
    private var grandModel: GoodsListGrandModel = GoodsListGrandModel() {
        didSet {
            bottomView.totalCount = grandModel.total
        }
    }
    
    private var isShouldRemoveDisapper: Bool = false

    private lazy var navigationBar: GoodsListNavigationBar = {
        let view = GoodsListNavigationBar()
        view.isHiddenBatch = true
        view.isHideenQrButton = isMulti
        return view
    }()
    
    private lazy var filterView: GoodsSelectFilterView = {
        let view = GoodsSelectFilterView()
        return view
    }()
    
    private lazy var bottomView: GoodsSelectBottomView = {
        let view = GoodsSelectBottomView()
        view.isMulti = isMulti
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

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        GoodsFilterDataManager.shared.loadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if isFirstDidAppear {
            collectionView.refreshHeader?.beginRefreshing()
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard isShouldRemoveDisapper else { return }
        navigationController?.viewControllers.removeAll(self)
    }

}

private extension GoodsSelectViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(collectionView)
        view.addSubview(filterView)
        view.addSubview(bottomView)
        view.addSubview(navigationBar)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        filterView.snp.makeConstraints { make in
            make.top.equalTo(navigationBar.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(filterView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }

    func setupBind() {
        navigationBar.backButton.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.customDismiss()
        }).disposed(by: rx.disposeBag)
        
        navigationBar.editingDidEndRelay.subscribe(onNext: {[weak self] (text) in
            self?.handleSearch(text)
        }).disposed(by: rx.disposeBag)
        navigationBar.qrcodeScanRley.subscribe(onNext: {[weak self] (_) in
            self?.handleQrScan()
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
        
        bottomView.confirmNextRelay.subscribe(onNext: {[weak self] in
            self?.handleConfirmNext()
        }).disposed(by: rx.disposeBag)
        bottomView.selectedAllRelay.subscribe(onNext: {[weak self] isSelcted in
            self?.handleSelecteAll(isSelcted)
        }).disposed(by: rx.disposeBag)
    }
    
    func customDismiss() {
        if let navigationController {
            navigationController.dismiss(animated: true)
        } else {
            dismiss(animated: true)
        }
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIGoods.list(page: collectionView.askPage, filterBody: filetrBody).subscribe {[weak self] detail in
            ToastManager.hideLoading()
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
            selectedHistoryList.append(contentsOf: dataList)
        } else {
            selectedGoodsIds.removeAll()
        }
        collectionView.reloadData()
        bottomView.selectedCount = selectedGoodsIds.count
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
        vc.isHiddenStatus = filetrBody.localIsOnlyOn
    }
    
    func handleChangeRank(_ orderByColumn: String?, isAsc: String?) {
        filetrBody.orderByColumn = orderByColumn
        filetrBody.isAsc = isAsc
        loadData(isMore: false)
    }
    
    func handleConfirmNext() {
        let selectList = selectedHistoryList.filter({ selectedGoodsIds.contains($0.erpProductId) })
        guard let first = selectList.first else {
            ToastManager.showText("请先选择商品")
            return
        }
        if isMulti {
            multiChoiceGoodsCompletion?(selectList)
        } else {
            singleChoiceGoodsCompletion?(first)
        }
        customDismiss()
    }
    
    func handleSearch(_ text: String) {
        filetrBody.keyWord = text
        ToastManager.showLoading()
        loadData(isMore: false)
    }
    
    func handleQrScan() {
        SceneManager.qrCodeScanGoods { goods in
            guard self.isMulti else {
                self.singleChoiceGoodsCompletion?(goods)
                self.customDismiss()
                return
            }
            self.selectedGoodsIds.insert(goods.erpProductId)
            self.selectedHistoryList.append(goods)
            self.bottomView.selectedCount = self.selectedGoodsIds.count
        }
    }
}

extension GoodsSelectViewController: UICollectionViewDataSource, UICollectionViewDelegate {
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
        
        guard isMulti else {
            selectedGoodsIds.removeAll()
            selectedHistoryList.removeAll()
            selectedGoodsIds.insert(model.erpProductId)
            selectedHistoryList.append(model)
            collectionView.reloadData()
            return
        }
        if selectedGoodsIds.contains(model.erpProductId) {
            selectedGoodsIds.remove(model.erpProductId)
            selectedHistoryList.removeAll(where: { $0.erpProductId == model.erpProductId })
        } else {
            selectedGoodsIds.insert(model.erpProductId)
            selectedHistoryList.append(model)
        }
        bottomView.selectedCount = selectedGoodsIds.count
        collectionView.reloadData()
    }
}
