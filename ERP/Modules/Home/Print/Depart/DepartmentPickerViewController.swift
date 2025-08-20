//
//  DepartmentPickerViewController.swift
//  ERP
//
//  Created by wyman on 2025/5/10.
//

import UIKit
import MarkhorKit

import JXSegmentedView
import JXPagingView

typealias DepartmentPickerCompletion = ((DeptTreeModel) -> ())

class DepartmentPickerViewController: TitleSheetViewController {
    
    var selectedCompletion: DepartmentPickerCompletion?
    
    private var titles: [String] = []
    private var listViews: [DepartmentListView] = []
    
    private var rootModel: DeptTreeModel = DeptTreeModel()
    
    private lazy var pagingView: JXPagingView = {
        let pagingView = JXPagingView(delegate: self)
        pagingView.backgroundColor = .clear
        pagingView.mainTableView.backgroundColor = .clear
        return pagingView
    }()

    private lazy var segmentedView: JXSegmentedView = {
        let segmentedView = JXSegmentedView()
        segmentedView.backgroundColor = .white
        segmentedView.dataSource = segmentedDataSource
        segmentedView.delegate = self
        segmentedView.listContainer = pagingView.listContainerView
        return segmentedView
    }()

    private lazy var segmentedDataSource: JXSegmentedTitleDataSource = {
        let segmentedDataSource = JXSegmentedTitleDataSource()
        segmentedDataSource.titles = titles
        segmentedDataSource.titleNormalFont = .medium(14)
        segmentedDataSource.titleSelectedFont = .medium(14)
        segmentedDataSource.titleNormalColor = .t18
        segmentedDataSource.titleSelectedColor = .theme
        segmentedDataSource.isTitleColorGradientEnabled = true
        segmentedDataSource.reloadData(selectedIndex: 0)
        segmentedDataSource.itemSpacing = 20
        segmentedDataSource.isItemSpacingAverageEnabled = false
        return segmentedDataSource
    }()

    override func viewDidLoad() {
        contentHeight = ScreenHelper.maxLength * 0.8
        super.viewDidLoad()
        setupUI()
        loadData()
    }
    
    static func show(_ selectedCompletion: DepartmentPickerCompletion?) {
        let vc = DepartmentPickerViewController()
        vc.selectedCompletion = selectedCompletion
        vc.customBottomShow()
    }

}

private extension DepartmentPickerViewController {
    func setupUI() {
        titleLabel.text = "选择部门"
        contentView.addSubview(pagingView)
        pagingView.snp.makeConstraints { make in
            make.top.equalTo(48)
            make.left.bottom.right.equalToSuperview()
        }
    }

    func loadData() {
        APICommonData.deptTree().subscribe {[weak self] list in
            guard let self = self else { return }
            self.rootModel.children = list
            selectedDept(self.rootModel)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    
    func selectedDept(_ model: DeptTreeModel) {
        guard model.children.count > 0 else {
            selectedCompletion?(model)
            customDismiss()
            return
        }
        if titles.count > 0 {
            titles[titles.count-1] = model.label
        }
        titles.append("请选择")
        segmentedDataSource.titles = titles
        
        addCollectionViewLevel(model.children)
        
        segmentedView.reloadData()
        pagingView.reloadData()
        segmentedView.selectItemAt(index: titles.count-1)
    }
    
    func addCollectionViewLevel(_ models: [DeptTreeModel]) {
        let listView = DepartmentListView()
        listView.dataList = models
        listView.selectdItemBlock = {[weak self] (model) in
            self?.selectedDept(model)
        }
        listViews.append(listView)
    }

}

extension DepartmentPickerViewController: JXPagingViewDelegate, JXSegmentedViewDelegate {
    func pagingView(_ pagingView: JXPagingView, initListAtIndex index: Int) -> any JXPagingViewListViewDelegate {
        return listViews[index]
    }
    
    func tableHeaderViewHeight(in pagingView: JXPagingView) -> Int {
        return 0
    }
    
    func tableHeaderView(in pagingView: JXPagingView) -> UIView {
        return UIView()
    }
    
    func heightForPinSectionHeader(in pagingView: JXPagingView) -> Int {
        return 48
    }
    
    func viewForPinSectionHeader(in pagingView: JXPagingView) -> UIView {
        return segmentedView
    }
    
    func numberOfLists(in pagingView: JXPagingView) -> Int {
        titles.count
    }
    
    
}
