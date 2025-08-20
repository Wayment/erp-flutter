//
//  StaffViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit

class StaffViewController: BaseViewController {
    
    private var departList: [DepartmentUserModel] = []
    
    private lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入员工名称"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = "新增员工"
        view.isHidden = true
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 52
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.rd.register(reusableCell: StaffViewCell.self)
        tableView.rd.register(reusableCell: StaffLeftViewCell.self)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        if UserManager.shared.permission.staff.add {
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData()
    }
}

private extension StaffViewController {
    func setupUI() {
        title = "员工管理"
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
        searchView.editingDidEndRelay.subscribe(onNext: {[weak self] _ in
            self?.loadData()
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleCreate()
        }).disposed(by: rx.disposeBag)
        
    }
    
    func loadData() {
        APIStaff.list(name: searchView.searchText).subscribe {[weak self] list in
            self?.departList = list
            self?.tableView.reloadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleCreate() {
        let vc = StaffEditViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleEdit(model: UserInfoModel) {
        let vc = StaffEditViewController()
        vc.staffId = model.userId
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension StaffViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return departList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let deaprt = departList[section]
        return deaprt.userList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: StaffLeftViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let deaprt = departList[indexPath.section]
        cell.model = deaprt.userList[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 52
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = StaffSectionHeaderView()
        let deaprt = departList[section]
        headerView.titleLabel.text = deaprt.deptName
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard UserManager.shared.permission.staff.edit else { return }
        let deaprt = departList[indexPath.section]
        let model = deaprt.userList[indexPath.row]
        handleEdit(model: model)
    }
    
}
