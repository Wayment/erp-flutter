//
//  StocktakingViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit
import JXPagingView
import JXSegmentedView

class StocktakingViewController: BaseViewController {
    
    private var typeList: [StocktakingPageType] = StocktakingPageType.allCases
    private lazy var typeVCList: [StocktakingPageViewController] = {
        return typeList.map({ StocktakingPageViewController(pageType: $0) })
    }()
    
    private var kSectionHeight: CGFloat = 44
    
    private lazy var createButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("添加盘点", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(9)
        btn.setImage(UIImage(named: "warehouse_inventory_tool_create"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageTop, space: 2)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.createInventory()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = !UserManager.shared.permission.stocktaking.add
        return btn
    }()
    
    private lazy var searchView: StocktakingSearchView = {
        let view = StocktakingSearchView()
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

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension StocktakingViewController {
    func setupUI() {
        title = "库存盘点"
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: createButton)
        segmentedView.listContainer = pagingView.listContainerView
        view.addSubview(pagingView)
        view.addSubview(searchView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        pagingView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }
    }

    func setupBind() {
        searchView.searchView.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.handleSearch(text)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleSearch(_ text: String?) {
        typeVCList.forEach({ $0.searchName = text })
        typeVCList[segmentedView.selectedIndex].askLoadData()
    }
    
    func createInventory() {
        let vc = StocktakingCreateViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension StocktakingViewController: JXPagingViewDelegate {
    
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
