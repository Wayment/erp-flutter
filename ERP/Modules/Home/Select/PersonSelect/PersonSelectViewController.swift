//
//  PersonSelectViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

/// 员工岗位类型，1=回收员，2=推广员，3=客服，4=销售员，5= 入库员
enum PersonSelectType: Int {
    case recycler = 1
    case promoter = 2
    case customer = 3
    case saler    = 4
    case importer = 5
    
    var title: String {
        switch self {
        case .recycler: return "回收员"
        case .promoter: return "推广员"
        case .customer: return "客服"
        case .saler:    return "销售员"
        case .importer: return "入库员"
        }
    }
}

typealias SingleChoiceStaffCompletion = ((_ staff: UserInfoModel) -> ())
typealias MultiChoiceStaffCompletion = ((_ staffs: [UserInfoModel]) -> ())

class PersonSelectViewController: BaseViewController {
    
    var singleChoiceStaffBlock: SingleChoiceStaffCompletion?
    var multiChoiceStaffBlock: MultiChoiceStaffCompletion?
    
    var selectedIdSet: Set<Int> = []
    var historySelectedList: [UserInfoModel] = []

    private let isMulti: Bool
    private let listType: PersonSelectType
    
    private var sectionList: [DepartmentUserModel] = []
    
    private lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入员工名称/编号"
        view.mk.setTopLine(color: .lineae)
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: PersonSelectViewCell.self)
        var bottomInset = ScreenHelper.safeBottomMargin
        if isMulti {
            bottomInset += 68
        }
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: bottomInset, right: 0)
        tableView.backgroundColor = .clear
        return tableView
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        view.isHidden = !isMulti
        return view
    }()
    
    init(listType: PersonSelectType, isMulti: Bool) {
        self.listType = listType
        self.isMulti = isMulti
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }

}

private extension PersonSelectViewController {
    func setupUI() {
        title = listType.title
        view.addSubview(searchView)
        view.addSubview(tableView)
        view.addSubview(bottomView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        searchView.editingDidEndRelay.subscribe(onNext: {[weak self] _ in
            self?.loadData()
        }).disposed(by: rx.disposeBag)
        bottomView.cancleRelay.subscribe(onNext: {[weak self] _ in
            self?.navigationController?.popViewController(animated: true)
        }).disposed(by: rx.disposeBag)
        bottomView.confirmRelay.subscribe(onNext: {[weak self] _ in
            self?.handleMultiConfirm()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleMultiConfirm() {
        var selectedList: [UserInfoModel] = []
        selectedList = historySelectedList.filter({ selectedIdSet.contains($0.userId) })
        multiChoiceStaffBlock?(selectedList)
        navigationController?.popViewController(animated: true)
    }
    
    func loadData() {
        APICommonData.staffList(searchView.searchText, listType: listType).subscribe {[weak self] list in
            self?.sectionList = list
            self?.tableView.reloadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}


extension PersonSelectViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return sectionList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let data = sectionList[section]
        return data.userList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: PersonSelectViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let data = sectionList[indexPath.section]
        let model = data.userList[indexPath.row]
        cell.model = model
        cell.isCustomSelected = selectedIdSet.contains(model.userId)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 36
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = PersonSelectSectionView()
        let data = sectionList[section]
        headerView.title = data.deptName
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let data = sectionList.get(at: indexPath.section) else { return }
        guard let user = data.userList.get(at: indexPath.row) else { return }
        guard !user.isBlock else {
            ToastManager.showText("当前用户已冻结，请选择其他用户")
            return
        }
        guard isMulti else {
            singleChoiceStaffBlock?(user)
            navigationController?.popViewController(animated: true)
            return
        }
        
        if selectedIdSet.contains(user.userId) {
            selectedIdSet.remove(user.userId)
            historySelectedList.removeAll(where: { $0.userId == user.userId })
        } else {
            selectedIdSet.insert(user.userId)
            historySelectedList.append(user)
        }
        tableView.reloadData()
    }
    
}
