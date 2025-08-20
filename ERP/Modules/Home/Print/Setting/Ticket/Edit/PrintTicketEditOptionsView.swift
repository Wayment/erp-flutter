//
//  PrintTicketEditOptionsView.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit

class PrintTicketEditOptionsView: UIView {
    
    var selectedTicketItemBlock: ((_ list: [PrintTicketConfirmItemModel]) -> ())?
    
    var selectedCategoryIds: String? {
        guard categoryList.count > 0 else { return nil }
        var list: [GoodsCategoryModel] = []
        for (index, item) in categoryList.enumerated() {
            if tagsView.selectedIndexSet.contains(index) {
                list.append(item)
            }
        }
        let ids = list.map({ "\($0.erpCategoryId)" }).joined(separator: ",")
        return ids
    }
    
    var defaultSelecteCategoryIds: String = "" {
        didSet {
            let ids = defaultSelecteCategoryIds.split(separator: ",").compactMap({ Int($0) })
            let idsSet: Set<Int> = Set(ids)
            var indexList: [Int] = []
            for (index, item) in categoryList.enumerated() {
                if idsSet.contains(item.erpCategoryId) {
                    indexList.append(index)
                }
            }
            tagsView.selectedIndexSet = Set(indexList)
            tagsView.dataSource = categoryList.map({ $0.categoryName })
            tagsView.reloadData()
        }
    }
    
    var defaultSelectedTicketItemList: [PrintTicketConfirmItemModel] = [] {
        didSet {
            let ids = defaultSelectedTicketItemList.map({ $0.contentId })
            let idsSet: Set<Int> = Set(ids)
            var indexList: [Int] = []
            for (index, item) in ticketItemList.enumerated() {
                if idsSet.contains(item.contentId) {
                    indexList.append(index)
                }
            }
            tagsView.selectedIndexSet = Set(indexList)
            tagsView.dataSource = ticketItemList.map({ $0.contentName })
            tagsView.reloadData()
        }
    }

    var categoryList: [GoodsCategoryModel] = [] {
        didSet {
            tagsView.dataSource = categoryList.map({ $0.categoryName })
            tagsView.reloadData()
        }
    }
    
    var ticketItemList: [PrintTicketConfirmItemModel] = [] {
        didSet {
            //初始化一次
            guard tagsView.dataSource.count == 0 else { return }
            var defaultIndexSet: Set<Int> = []
            for (index, item) in ticketItemList.enumerated() {
                if item.isCurrentDispay {
                    defaultIndexSet.insert(index)
                }
            }
            tagsView.selectedIndexSet = defaultIndexSet
            tagsView.dataSource = ticketItemList.map({ $0.contentName })
            tagsView.reloadData()
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        view.minimumLineSpacing = 10;
        view.minimumInteritemSpacing = 10;
        view.isSingleSelect = false
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension PrintTicketEditOptionsView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(ScreenHelper.minLength)
            make.height.equalTo(44+28+44)
        }
        addSubview(titleLabel)
        addSubview(tagsView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
        }
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
        }
        
    }
    
    func updateSelectedTicketItem() {
        let indexSet = tagsView.selectedIndexSet
        var selectedList: [PrintTicketConfirmItemModel] = []
        for (index, item) in ticketItemList.enumerated() {
            if indexSet.contains(index) {
                selectedList.append(item)
            }
        }
        selectedTicketItemBlock?(selectedList)
    }
}

extension PrintTicketEditOptionsView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.imageAlignmentMode = .left
        item.contentView.backgroundColor = UIColor.clear
        item.contentInset = UIEdgeInsets(top: 1, left: 1, bottom: 1, right: 1)
        item.normalImage = UIImage(named: "square_select_normal")
        item.selectIedImage = UIImage(named: "square_select_selected")
        item.titleLabel.textColor = .t44
        item.titleLabel.font = .regular(14)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
        
        guard ticketItemList.count > 0 else { return }
        if item.isSelected && ticketItemList[index].mapField == "deptName" {
            DepartmentPickerViewController.show {[weak self] deptModel in
                DDLogDebug("跳转部门选择")
                guard let self else { return }
                self.ticketItemList[index].defaultContent = deptModel.label
                self.updateSelectedTicketItem()
            }
        } else {
            updateSelectedTicketItem()
        }

    }
    
    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        snp.updateConstraints { make in
            make.height.equalTo(44+28+sumHeight)
        }
    }
    
}
