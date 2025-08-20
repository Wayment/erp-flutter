//
//  LogsViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit
import JXPagingView
import JXSegmentedView

enum LogsPageType {
    case goods
    case order
    
    var name: String {
        switch self {
        case .goods: return "商品操作记录"
        case .order: return "订单操作记录"
        }
    }
}

class LogsViewController: BaseViewController {
    
    private var pageTypeList: [LogsPageType] = [.goods]
    private var kSectionHeight: CGFloat = 44
    
    private lazy var pagingView: JXPagingListRefreshView = {
        let view = JXPagingListRefreshView(delegate: self, listContainerType: .scrollView)
        view.backgroundColor = .white
        view.mainTableView.backgroundColor = .clear
        view.listContainerView.listCellBackgroundColor = .clear
        return view
    }()
    private lazy var segmentedViewDataSource: JXSegmentedTitleDataSource = {
        let dataSource = JXSegmentedTitleDataSource()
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
        
        if UserManager.shared.permission.log.orderList {
            pageTypeList.append(.order)
        }
        segmentedViewDataSource.titles = pageTypeList.map({ $0.name })
    }

}

private extension LogsViewController {
    func setupUI() {
        title = "修改记录"
        segmentedView.listContainer = pagingView.listContainerView
        view.addSubview(pagingView)
        pagingView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }

    }

    func setupBind() {
    
    }
}

extension LogsViewController: JXPagingViewDelegate {
    
    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> any JXPagingViewListViewDelegate {
        let pageType = pageTypeList[index]
        if pageType == .goods {
            let featureVC = GoodsLogsViewController()
            return featureVC
        } else {
            let featureVC = OrderLogsViewController()
            return featureVC
        }
    }
    
    func tableHeaderViewHeight(in pagingView: JXPagingView) -> Int {
        return 0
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
        return pageTypeList.count
    }
    
    func scrollViewClassInListContainerView(in pagingView: JXPagingView) -> AnyClass? {
        return FullScreenGestureScrollView.self
    }
    
}
