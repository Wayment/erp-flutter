//
//  GoodsDetailViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import JXPagingView
import JXSegmentedView

extension JXPagingListContainerView: @retroactive JXSegmentedViewListContainer {}

enum GoodsDetailPageType: Int, CaseIterable {
    case info
    case business
    case operate
    
    var title: String {
        switch self {
        case .info:         return "商品信息"
        case .business:     return "业务记录"
        case .operate:      return "编辑记录"
        }
    }
}

class GoodsDetailViewController: BaseViewController {
    
    private var goodsId: Int
    private var goodsDetail: GoodsModel? {
        didSet {
            headerView.model = goodsDetail
            infoVC?.model = goodsDetail
            bottomView.model = goodsDetail
        }
    }
    
    private var infoVC: GoodsDetailInfoViewController?
    private var typeList: [GoodsDetailPageType] = GoodsDetailPageType.allCases
    
    private var kHeaderHeight: CGFloat = 324+44
    private var kSectionHeight: CGFloat = 44
    
    private lazy var headerView: GoodsDetailHeaderView = {
        let view = GoodsDetailHeaderView()
        return view
    }()
    
    private lazy var bottomView: GoodsDetailBottomView = {
        let view = GoodsDetailBottomView()
        return view
    }()
    
    private lazy var pagingView: JXPagingListRefreshView = {
        let view = JXPagingListRefreshView(delegate: self, listContainerType: .scrollView)
        view.backgroundColor = .white
        view.mainTableView.backgroundColor = .clear
        view.listContainerView.listCellBackgroundColor = .clear
        return view
    }()
    private lazy var segmentedViewDataSource: JXSegmentedTitleDataSource = {
        let dataSource = JXSegmentedTitleDataSource()
        dataSource.titles = typeList.map({ $0.title })
        dataSource.titleNormalFont = .regular(14)
        dataSource.titleSelectedFont = .medium(14)
        dataSource.titleSelectedColor = .theme
        dataSource.titleNormalColor = .t99
        dataSource.isTitleColorGradientEnabled = true
        dataSource.isTitleZoomEnabled = false
        dataSource.isItemSpacingAverageEnabled = true
        return dataSource
    }()
    
    private lazy var segmentedView: JXSegmentedView = {
        let view = JXSegmentedView(frame: CGRect(x: 0, y: 0, width: ScreenHelper.minLength, height: kSectionHeight))
        view.backgroundColor = UIColor.clear
        view.dataSource = segmentedViewDataSource
        view.isContentScrollViewClickTransitionAnimationEnabled = false
        
        let indicator = JXSegmentedIndicatorLineView()
        indicator.indicatorColor = .theme
        indicator.verticalOffset = 6
        indicator.indicatorWidth = 20
        indicator.indicatorHeight = 2
        view.indicators = [indicator]
        
        return view
    }()
    
    init(goodsId: Int) {
        self.goodsId = goodsId
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadDetail()
    }
}

private extension GoodsDetailViewController {
    func setupUI() {
        title = "商品详情"
        segmentedView.listContainer = pagingView.listContainerView
        view.addSubview(pagingView)
        view.addSubview(bottomView)
        pagingView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top).offset(0)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+56)
        }
    }

    func setupBind() {
        headerView.copyRelay.subscribe(onNext: {[weak self] in
            self?.handleCopy()
        }).disposed(by: rx.disposeBag)
        headerView.bookRelay.subscribe(onNext: {[weak self] in
            self?.handleBook()
        }).disposed(by: rx.disposeBag)
        headerView.hidePriceRelay.subscribe(onNext: {[weak self] isHidden in
            self?.handleHiddenPrice(isHidden)
        }).disposed(by: rx.disposeBag)
        
        bottomView.editRelay.subscribe(onNext: {[weak self] in
            self?.handleEdit()
        }).disposed(by: rx.disposeBag)
        bottomView.changeStockRelay.subscribe(onNext: {[weak self] in
            self?.handleChangeStock()
        }).disposed(by: rx.disposeBag)
        bottomView.printRelay.subscribe(onNext: {[weak self] in
            self?.handlePrint()
        }).disposed(by: rx.disposeBag)
        
        bottomView.putOffRelay.subscribe(onNext: {[weak self] in
            self?.handlePutOff()
        }).disposed(by: rx.disposeBag)
        bottomView.putOnRelay.subscribe(onNext: {[weak self] in
            self?.askPutOn()
        }).disposed(by: rx.disposeBag)
        bottomView.billingRelay.subscribe(onNext: {[weak self] in
            self?.handleBilling(.sale)
        }).disposed(by: rx.disposeBag)
    }
    
    func loadDetail() {
        APIGoods.readDetail(goodsId).subscribe {[weak self] detail in
            self?.goodsDetail = detail
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleEdit() {
        let vc = GoodsImportViewController()
        vc.goodsId = goodsId
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleHiddenPrice(_ isHidden: Bool) {
        if isHidden {
            kHeaderHeight = 324+44-151
        } else {
            kHeaderHeight = 324+44
        }
        pagingView.resizeTableHeaderViewHeight(animatable: true, duration: 0.15, curve: .linear)
    }
    
    func handleChangeStock() {
        let optionList = ["退还来源方（其他出库）"]
        ERPAlertController.showOptionsSheet(title: "改库存", optionList: optionList) {[weak self] index in
            self?.handleBilling(.other)
        }
    }
    
    func handlePrint() {
        guard let goodsDetail else { return }
        SceneManager.printGoods(goodsDetail)
    }
    
    func handlePutOff() {
        ERPAlertController.showConfirm(title: "是否确定取消上架", confirmHandler:  {[weak self] _ in
            self?.askPutOff()
        })
    }
    
    func askPutOff() {
        ToastManager.showLoading()
        let itemList = [goodsId].map({ GoodsBatchItemBody(erpProductId: $0) })
        APIGoods.batchStatus(.putoff, itemList: itemList).subscribe {[weak self] _ in
            ToastManager.showSuccess("操作成功")
            self?.loadDetail()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleBilling(_ salesType: OrderSalesType) {
        SceneManager.exprotGoods(goodsDetail, salesType: salesType)
    }
    
    func askPutOn() {
        ToastManager.showLoading()
        let itemList = [goodsId].map({ GoodsBatchItemBody(erpProductId: $0) })
        APIGoods.batchStatus(.puton, itemList: itemList).subscribe {[weak self] _ in
            ToastManager.showSuccess("操作成功")
            self?.loadDetail()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleCopy() {
        let vc = GoodsImportViewController()
        vc.copyDetail = goodsDetail
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleBook() {
        guard let goodsDetail else { return }
        let vc = GoodsBookCreateViewController()
        vc.goodsDetail = goodsDetail
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension GoodsDetailViewController: JXPagingViewDelegate {
    
    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> any JXPagingViewListViewDelegate {
        let type = typeList[index]
        switch type {
        case .info:
            let featureVC = GoodsDetailInfoViewController()
            featureVC.model = goodsDetail
            infoVC = featureVC
            return featureVC
        default:
            let featureVC = GoodsDetailLogViewController(goodsId: goodsId, logPageType: type)
            return featureVC
        }
    }
    
    func tableHeaderViewHeight(in pagingView: JXPagingView) -> Int {
        return Int(kHeaderHeight)
    }
    
    func tableHeaderView(in pagingView: JXPagingView) -> UIView {
        return headerView
    }
    
    func heightForPinSectionHeader(in pagingView: JXPagingView) -> Int {
        return Int(kSectionHeight)
    }
    
    func viewForPinSectionHeader(in pagingView: JXPagingView) -> UIView {
        return segmentedView
    }
    
    func numberOfLists(in pagingView: JXPagingView) -> Int {
        return typeList.count
    }
    
    func scrollViewClassInListContainerView(in pagingView: JXPagingView) -> AnyClass? {
        return FullScreenGestureScrollView.self
    }
    
}
