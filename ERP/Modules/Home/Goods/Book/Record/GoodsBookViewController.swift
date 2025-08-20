//
//  GoodsBookViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit
import JXPagingView
import JXSegmentedView

class GoodsBookViewController: BaseViewController {
    
    private var typeList: [ReservationStatus] = [.wait, .done]
    private var typeVCList: [GoodsBookPageViewController] = []
    
    private var kSectionHeight: CGFloat = 44
    
    private lazy var navigationBar: GoodsBookNavigationBar = {
        let view = GoodsBookNavigationBar()
        view.isHiddenFilter = true
        return view
    }()
    
    private lazy var headerView: GoodsBookHeaderView = {
        let view = GoodsBookHeaderView()
        view.model = nil
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = "创建预定"
        view.isHidden = true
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
        dataSource.titles = typeList.map({ $0.name })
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

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        
        if UserManager.shared.permission.reservation.add {
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }

}

private extension GoodsBookViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(navigationBar)
        view.addSubview(headerView)
        view.addSubview(bottomView)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        headerView.snp.makeConstraints { make in
            make.top.equalTo(navigationBar.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(73)
        }
        bottomView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalTo(ScreenHelper.safeBottomMargin+68)
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        
        segmentedView.listContainer = pagingView.listContainerView
        view.addSubview(pagingView)
        pagingView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
        
        typeList.forEach { status in
            let vc = GoodsBookPageViewController(pageType: status)
            vc.updateStaticBlock = {[weak self] model in
                self?.headerView.model = model
            }
            typeVCList.append(vc)
        }
    }

    func setupBind() {
        navigationBar.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            guard let self else { return }
            self.typeVCList.forEach({ $0.searchName = text })
            self.typeVCList[self.segmentedView.selectedIndex].askReloadData()
        }).disposed(by: rx.disposeBag)
        navigationBar.qrcodeScanRley.subscribe(onNext: {[weak self] _ in
            self?.handleQrCodeScan()
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] _ in
            self?.toCreate()
        }).disposed(by: rx.disposeBag)
    }
    
    func toCreate() {
        let vc = GoodsBookCreateViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleQrCodeScan() {
        SceneManager.qrCodeScanGoods { result in
//            SceneManager.goodsDetail(result.erpProductId)
        }
    }

}


extension GoodsBookViewController: JXPagingViewDelegate {
    
    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> any JXPagingViewListViewDelegate {
        return typeVCList[index]
    }
    
    func tableHeaderViewHeight(in pagingView: JXPagingView) -> Int {
        return Int(0)
    }
    
    func tableHeaderView(in pagingView: JXPagingView) -> UIView {
        return UIView()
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
