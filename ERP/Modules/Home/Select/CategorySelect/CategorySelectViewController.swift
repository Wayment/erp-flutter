//
//  CategorySelectViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

typealias SingleChoiceCategoryCompletion = ((_ model: GoodsCategoryModel) -> ())
typealias MultiChoiceCategoryCompletion = ((_ models: [GoodsCategoryModel]) -> ())

class CategorySelectViewController: BaseViewController {
    
    var singleChoiceCategoryBlock: SingleChoiceCategoryCompletion?
    var multiChoiceCategoryBlock: MultiChoiceCategoryCompletion?
    
    var isMulti: Bool = false
    var selectedIdSet: Set<Int> = []

    private var dataList: [GoodsCategoryModel] = []
    
    private lazy var leftView: CategorySelectFirstView = {
        let view = CategorySelectFirstView()
        return view
    }()
    
    private lazy var rightView: CategorySelectSecondView = {
        let view = CategorySelectSecondView()
        view.isMulti = isMulti
        view.selectedIdSet = selectedIdSet
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        view.isHidden = !isMulti
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }

}

private extension CategorySelectViewController {
    func setupUI() {
        title = "品类"
        view.addSubview(leftView)
        view.addSubview(rightView)
        view.addSubview(bottomView)
        view.mk.setTopLine(color: .lineae, top: ScreenHelper.navigationBarMaxY)
        leftView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.bottom.equalToSuperview()
            make.width.equalTo(81)
        }
        rightView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.equalTo(leftView.snp.right)
            make.bottom.right.equalToSuperview()
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        leftView.selectSectionBlock = {[weak self] section in
            self?.rightView.selectedSection = section
        }
        rightView.singleChoiceCategoryBlock = {[weak self] model in
            self?.singleChoiceCategoryBlock?(model)
            self?.navigationController?.popViewController(animated: true)
        }
        bottomView.cancleRelay.subscribe(onNext: {[weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        }).disposed(by: rx.disposeBag)
        bottomView.confirmRelay.subscribe(onNext: {[weak self] _ in
            self?.handleMultiConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleMultiConfirm() {
        var selectedList: [GoodsCategoryModel] = []
        let selectedIds = rightView.selectedIdSet
        leftView.dataList.forEach { section in
            section.children.forEach { category in
                if selectedIds.contains(category.erpCategoryId) {
                    selectedList.append(category)
                }
            }
        }
        multiChoiceCategoryBlock?(selectedList)
        navigationController?.popViewController(animated: true)
    }
    
    func loadData() {
        APICommonData.categoryList(isHot: false).subscribe {[weak self] list in
            self?.buildData(list)
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func buildData(_ list: [GoodsCategoryModel]) {
        var firstList = list.filter({ $0.parentId == 0 })
        for (index, item) in firstList.enumerated() {
            let children = list.filter({ $0.parentId == item.erpCategoryId })
            firstList[index].children = children
        }
        leftView.dataList = firstList
        rightView.selectedSection = firstList.first
    }
    
}
