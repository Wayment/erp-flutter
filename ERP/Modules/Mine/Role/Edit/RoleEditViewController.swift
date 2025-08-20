//
//  RoleEditViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit
import RxSwift

class RoleEditViewController: BaseViewController {
    
    var roleId: Int?
    private var roleGrandModel: UserRoleGrandModel?
    private var checkedKeys: Set<Int> = []
    
    private lazy var headerView: RoleEditHeaderView = {
        let view = RoleEditHeaderView(frame: CGRect(x: 0, y: 0, width: ScreenHelper.minLength, height: 52*2+ScreenHelper.maxLength*1.8))
        view.updateHeightBlock = {[weak self] height in
            self?.handleUpdateHeaderHeight(height)
        }
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        return view
    }()
    
    
    private var dataList: [RoleMenuModel] = []
    private var kjtreeInstance: KJTree = KJTree()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.rd.register(reusableCell: RoleEditSecondViewCell.self)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        tableView.tableHeaderView = headerView
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }

}

private extension RoleEditViewController {
    func setupUI() {
        title = "管理角色编辑"
        view.addSubview(bottomView)
        view.addSubview(tableView)
        
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }
    
    /// 更新header
    func handleUpdateHeaderHeight(_ height: CGFloat) {
        headerView.frame = CGRect(x: 0, y: 0, width: ScreenHelper.minLength, height: height)
        tableView.tableHeaderView = headerView
    }
    
    func loadData() {
        if let roleId = roleId {
            loadRoleDetail(roleId)
        } else {
            loadTreeData()
        }
    }
    
    func loadRoleDetail(_ roleId: Int) {
        let dictDataSignal = APIRole.dictData()
        let detailSignal = APIRole.detail(roleId)
        Single.zip(dictDataSignal, detailSignal).subscribe {[weak self] (dictData, detail) in
            let (salesList, priceList, goodsList) = dictData
            self?.headerView.updateHeader(salesList: salesList, priceList: priceList, goodsList: goodsList)
            
            self?.roleGrandModel = detail
            self?.headerView.roleGrandModel = detail
            self?.checkedKeys = Set(detail.checkedKeys)
            self?.dataList = detail.menus
            self?.buildTreeData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

    func loadTreeData() {
        let dictDataSignal = APIRole.dictData()
        let treeDataSignal = APICommonData.roleMenuTree()
        Single.zip(dictDataSignal, treeDataSignal).subscribe {[weak self] (dictData, list) in
            let (salesList, priceList, goodsList) = dictData
            self?.headerView.updateHeader(salesList: salesList, priceList: priceList, goodsList: goodsList)
            
            self?.dataList = list
            self?.buildTreeData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func buildTreeData() {
        
        var arrayTree:[Parent] = []
        for item in dataList {
            let parent = Parent(expanded: true) { () -> [Child] in
                return tansTreeData(item)
            }
            if checkedKeys.count > 0 {
                if checkedKeys.contains(item.id) {
                    parent.selectState = .all
                }
            }
            parent.originData = item
            arrayTree.append(parent)
        }
        
        /// 有子项选中的，需要更新父子节点状态
        if checkedKeys.count > 0 {
            for parent in arrayTree {
                kjtreeInstance.updateParentNodeSelectedState(parent)
            }
        }
        
        kjtreeInstance = KJTree(Parents: arrayTree)
        kjtreeInstance.isInitiallyExpanded = false
        tableView.reloadData()
        

    }
    
    func tansTreeData(_ model: RoleMenuModel) -> [Child] {
        if model.children.count > 0 {
            var childs: [Child] = []
            for item in model.children {
                let list = tansTreeData(item)
                let child = Child(expanded: false) { () -> [Child] in
                    return list
                }
                if checkedKeys.count > 0 {
                    if checkedKeys.contains(item.id) {
                        child.selectState = .all
                    }
                }
                child.originData = item
                childs.append(child)
            }
            return childs
        } else {
            return []
        }
    }

    func setupBind() {
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleConfrim()
        }).disposed(by: rx.disposeBag)
        bottomView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.navigationController?.popViewController(animated: true)
        }).disposed(by: rx.disposeBag)
    }
    
    func handleConfrim() {
        guard var body = headerView.getConfigData() else {
            return
        }
        
        /// 获取当前所有选择的菜单id
        let allSelectedNodeList =  kjtreeInstance.getAllSelectedNodes()
        let selectedMenus = allSelectedNodeList.compactMap({ $0.originData as? RoleMenuModel })
        let selectedMenuIds = selectedMenus.map({ $0.id })
        let selectedMenuTitles = selectedMenus.map({ $0.label })
        DDLogDebug("selectedMenus: \(selectedMenuTitles)")
        DDLogDebug("selectedMenuIds: \(selectedMenuIds)")
        
        body.menuIds = selectedMenuIds
        DDLogDebug("ask body:\(body.toJSONString() ?? "")")
        if let roleId {
            guard let roleGrandModel else { return }
            body.roleId = roleId
            body.status = roleGrandModel.data.status
            body.updateTime = roleGrandModel.data.updateTime
            handleUpdateRole(body)
        } else {
            handleCreateRole(body)
        }
    }
    
    func handleCreateRole(_ body: RoleBody) {
        ToastManager.showLoading()
        APIRole.create(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("创建成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleUpdateRole(_ body: RoleBody) {
        ToastManager.showLoading()
        APIRole.modify(body: body).subscribe {[weak self] _ in
            ToastManager.showSuccess("修改成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

}


extension RoleEditViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let total = kjtreeInstance.tableView(tableView, numberOfRowsInSection: section)
        return total
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: RoleEditSecondViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let node = kjtreeInstance.cellIdentifierUsingTableView(tableView, cellForRowAt: indexPath)
        cell.nodeData = node
        cell.selecteBlock = {[weak self] in
            let _ = self?.kjtreeInstance.tableView(tableView, choiseRowAt: indexPath)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 52
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let _ = kjtreeInstance.tableView(tableView, didSelectRowAt: indexPath)
    }

}
