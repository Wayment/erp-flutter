//
//  PrintSettingViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit
import JXPagingView
import JXSegmentedView

enum PrintSettingPageType: Int, CaseIterable {
    case ticket
    case receipt
    
    var title: String {
        switch self {
        case .ticket:   return "打印标签"
        case .receipt:  return "打印销售单"
        }
    }
}

class PrintSettingViewController: BaseViewController {
    
    private let kSectionHeight: CGFloat = 44
    
    private let pageList: [PrintSettingPageType] = PrintSettingPageType.allCases
    
    private lazy var pagingView: JXPagingListRefreshView = {
        let view = JXPagingListRefreshView(delegate: self, listContainerType: .scrollView)
        view.backgroundColor = .white
        view.mainTableView.backgroundColor = .clear
        view.listContainerView.listCellBackgroundColor = .clear
        return view
    }()
    private lazy var segmentedViewDataSource: JXSegmentedTitleDataSource = {
        let dataSource = JXSegmentedTitleDataSource()
        dataSource.titles = pageList.map({ $0.title })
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

private extension PrintSettingViewController {
    func setupUI() {
        title = "打印机设置"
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

extension PrintSettingViewController: JXPagingViewDelegate {
    
    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> any JXPagingViewListViewDelegate {
        let pageType = pageList[index]
        if pageType == .ticket {
            return PrintSettingTicketViewController()
        } else {
            return PrintSettingReceiptViewController()
        }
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
        return pageList.count
    }
    
    func scrollViewClassInListContainerView(in pagingView: JXPagingView) -> AnyClass? {
        return FullScreenGestureScrollView.self
    }
    
}
