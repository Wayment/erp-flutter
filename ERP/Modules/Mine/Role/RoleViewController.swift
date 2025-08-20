//
//  RoleViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit

class RoleViewController: BaseViewController {
    
    private var dataList: [UserRoleModel] = []
    
    private lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入角色名称"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = "创建角色"
        view.isHidden = true
        return view
    }()
    
    private lazy var tableView: RefreshTableView = {
        let tableView = RefreshTableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.rd.register(reusableCell: RoleViewCell.self)
        tableView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        tableView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        
        if UserManager.shared.permission.role.add {
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData(isMore: false)
    }

}

private extension RoleViewController {
    func setupUI() {
        title = "角色管理"
        view.addSubview(searchView)
        view.addSubview(bottomView)
        view.addSubview(tableView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        bottomView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalTo(ScreenHelper.safeBottomMargin+68)
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }

    func setupBind() {
        searchView.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleEditPage(nil)
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData(isMore: Bool) {
        let searchText = searchView.searchText
        tableView.updateAskPage(isMore: isMore)
        APIRole.list(page: tableView.askPage, roleName: searchText).subscribe {[weak self] list in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: list)
            } else {
                self.dataList = list
            }
            self.tableView.updateRefreshState(isMore: isMore, listSize: list.count)
            self.tableView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.tableView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleEditPage(_ roleId: Int?) {
        let vc = RoleEditViewController()
        vc.roleId = roleId
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension RoleViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: RoleViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.row]
        cell.model = model
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard UserManager.shared.permission.role.edit else { return }
        let role = dataList[indexPath.row]
        guard role.roleId > 1 else { return }
        handleEditPage(role.roleId)
    }
    
}
