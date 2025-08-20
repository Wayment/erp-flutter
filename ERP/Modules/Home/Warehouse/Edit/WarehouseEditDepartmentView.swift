//
//  WarehouseEditDepartmentView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditDepartmentView: UIView {
    
    var updateHeightBlock: (() -> ())?
    
    var selectedList: [DeptTreeModel] {
        return dataList.filter({ selectedIdSet.contains($0.id) })
    }
    
    var dataList: [DeptTreeModel] = [] {
        didSet {
            snp.updateConstraints { make in
                make.height.equalTo(12+headerHeight+rowHeight*dataList.count.cgFloat+12)
            }
            updateHeightBlock?()
            layoutIfNeeded()
            tableView.reloadData()
        }
    }
    
    var selectedIdSet: Set<Int> = []
    
    private let headerHeight: CGFloat = 44
    private let rowHeight: CGFloat = 52

    private lazy var headerView: WarehouseEditDepartmentHeaderView = {
        let view = WarehouseEditDepartmentHeaderView(frame: CGRect(x: 0, y: 0, width: ScreenHelper.minLength-32, height: headerHeight))
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = rowHeight
        tableView.separatorStyle = .none
        tableView.backgroundColor = .hex(0xf9f9f9)
        tableView.rd.register(reusableCell: WarehouseEditDepartmentViewCell.self)
        tableView.layer.cornerRadius = 8
        tableView.isScrollEnabled = false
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

private extension WarehouseEditDepartmentView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(ScreenHelper.minLength)
            make.height.equalTo(12+headerHeight+rowHeight*3+12)
        }
        addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 12, left: 16, bottom: 12, right: 16))
        }
        tableView.tableHeaderView = headerView
    }
    
    func handleSelcted(_ model: DeptTreeModel, isSelected: Bool) {
        if isSelected {
            selectedIdSet.insert(model.id)
        } else {
            selectedIdSet.remove(model.id)
        }
    }
}

extension WarehouseEditDepartmentView: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: WarehouseEditDepartmentViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.row]
        cell.model = model
        cell.isCustomSelected = selectedIdSet.contains(model.id)
        cell.selectRowBlock = {[weak self] isSelected in
            self?.handleSelcted(model, isSelected: isSelected)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
}
