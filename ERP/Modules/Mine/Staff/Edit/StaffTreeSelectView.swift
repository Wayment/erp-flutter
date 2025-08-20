//
//  StaffTreeSelectView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffTreeSelectView: UIView {
    
    var deptTree: [DeptTreeModel] = [] {
        didSet {
            buildTree()
        }
    }
    
    var selectedDept: DeptTreeModel? {
        didSet {
            selectedView.titleLabel.text = selectedDept?.label
        }
    }
    
    var originInfo: UserInfoModel? {
        didSet {
            guard let info = originInfo else { return }
            var dept = DeptTreeModel()
            dept.id = info.deptId
            dept.label = info.deptName
            selectedDept = dept
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        let attr1 = NSAttributedString(string: "*", font: .medium(16), textColor: .mainRed)
        let attr2 = NSAttributedString(string: "所属部门", font: .medium(16), textColor: .t18)
        label.attributedText = attr1 + attr2
        return label
    }()
    
    private lazy var selectedView: StaffTreeSelectHeaderView = {
        let view = StaffTreeSelectHeaderView()
        view.expandRelay.subscribe(onNext: {[weak self] isExpanded in
            self?.handleExpand(isExpanded)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private var kjtreeInstance: KJTree = KJTree()

    private lazy var treeView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 44
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: StaffTreeSelectViewCell.self)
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

private extension StaffTreeSelectView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(ScreenHelper.minLength)
        }
        addSubview(titleLabel)
        addSubview(selectedView)
        addSubview(treeView)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(20)
        }
        selectedView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        treeView.snp.makeConstraints { make in
            make.top.equalTo(88)
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(300)
        }
        mk.setTopLine(color: .lineae, top: 44)
    }
    
    func handleExpand(_ isExpanded: Bool) {
        kjtreeInstance.updateExpandState(isExpanded)
        treeView.reloadData()
    }
    
    func buildTree() {
        var arrayTree:[Parent] = []
        for dept in deptTree {
            let parent = Parent(expanded: true) { () -> [Child] in
                return transDept(dept)
            }
            parent.originData = dept
            arrayTree.append(parent)
        }
        
        kjtreeInstance = KJTree(Parents: arrayTree)
        kjtreeInstance.isInitiallyExpanded = false
        treeView.reloadData()
    }
    
    func transDept(_ model: DeptTreeModel) -> [Child] {
        if model.children.count > 0 {
            var childs: [Child] = []
            for item in model.children {
                let list = transDept(item)
                let ch = Child(expanded: false) { () -> [Child] in
                    return list
                }
                ch.originData = item
                childs.append(ch)
            }
            return childs
        } else {
            return []
        }
    }

}

extension StaffTreeSelectView: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let total = kjtreeInstance.tableView(tableView, numberOfRowsInSection: section)
        return total
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: StaffTreeSelectViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let node = kjtreeInstance.cellIdentifierUsingTableView(tableView, cellForRowAt: indexPath)
        cell.node = node
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let node = kjtreeInstance.tableView(tableView, didSelectRowAt: indexPath)
        DDLogDebug("didSelectRowAt:\(node.index)")
        guard let model = node.originData as? DeptTreeModel else { return }
//        guard model.children.count == 0 else { return }
        selectedDept = model
    }
    
}
