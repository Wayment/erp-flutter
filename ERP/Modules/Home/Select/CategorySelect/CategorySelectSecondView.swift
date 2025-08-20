//
//  CategorySelectSecondView.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class CategorySelectSecondView: UIView {
    
    var singleChoiceCategoryBlock: SingleChoiceCategoryCompletion?
    
    var selectedSection: GoodsCategoryModel? {
        didSet {
            dataList = selectedSection?.children ?? []
            tableView.reloadData()
        }
    }
    
    var isMulti: Bool = false
    var selectedIdSet: Set<Int> = []
    
    private var dataList: [GoodsCategoryModel] = []
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .grouped)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 36
        tableView.separatorStyle = .none		
        tableView.rd.register(reusableCell: CategorySelectSecondViewCell.self)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: ScreenHelper.safeBottomMargin, right: 0)
        tableView.backgroundColor = .white
        return tableView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension CategorySelectSecondView {
    func setupUI() {
        backgroundColor = .white
        addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20))
        }
    }
}


extension CategorySelectSecondView: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CategorySelectSecondViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.row]
        cell.model = model
        cell.isCustomSelected = selectedIdSet.contains(model.erpCategoryId)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let view = CategorySelectSecondSectionView()
        view.title = selectedSection?.categoryName
        return view
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = dataList[indexPath.row]
        guard isMulti else {
            singleChoiceCategoryBlock?(model)
            return
        }
        if selectedIdSet.contains(model.erpCategoryId) {
            selectedIdSet.remove(model.erpCategoryId)
        } else {
            selectedIdSet.insert(model.erpCategoryId)
        }
        tableView.reloadData()
    }
    
}
