//
//  StocktakingCreateViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class StocktakingCreateViewController: BaseViewController {
    
    private var selectedIdSet: Set<Int> = []
    
    private var searchName: String?
    
    private var listData: StocktakingWarehouseListModel = StocktakingWarehouseListModel()
    
    private lazy var headerView: StocktakingCreateHeaderView = {
        let view = StocktakingCreateHeaderView()
        return view
    }()
    
    private lazy var bottomToolsView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        view.confirmTitle = "完成创建"
        view.cancleTitle = "重置"
        return view
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.backgroundColor = .clear
        tableView.rd.register(reusableCell: StocktakingCreateViewCell.self)
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
    }

}

private extension StocktakingCreateViewController {
    func setupUI() {
        title = "创建盘点"
        
        view.addSubview(headerView)
        view.addSubview(tableView)
        view.addSubview(bottomToolsView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(88)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomToolsView.snp.top)
        }
        bottomToolsView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }
    
    func setupBind() {
        headerView.searchRelay.subscribe(onNext: {[weak self] text in
            self?.searchName = text
            self?.loadData()
        }).disposed(by: rx.disposeBag)
        
        bottomToolsView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleCreate()
        }).disposed(by: rx.disposeBag)
        bottomToolsView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.handleReset()
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        APIStocktaking.warehouseList(searchName).subscribe {[weak self] listData in
            self?.listData = listData
            self?.tableView.reloadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleCreate() {
        guard selectedIdSet.count > 0 else { return }
        let ids = selectedIdSet.map(String.init).joined(separator: ",")
        let isLock = headerView.isLock
        ToastManager.showLoading()
        APIStocktaking.create(ids: ids, isLock: isLock).subscribe {[weak self] _ in
            ToastManager.showSuccess("创建成功")
            self?.delayPopViewController()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleReset() {
        selectedIdSet.removeAll()
        tableView.reloadData()
    }
    
}


extension StocktakingCreateViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return listData.canSelectList.count
        } else {
            return listData.cannotSelectList.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        var dataList: [StocktakingWarehouseModel] = []
        if indexPath.section == 0 {
            dataList = listData.canSelectList
        } else {
            dataList = listData.cannotSelectList
        }
        let cell: StocktakingCreateViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.row]
        cell.model = model
        cell.isCustomSelected = selectedIdSet.contains(model.erpWarehouseId)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 44+10
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = StocktakingCreateSectionView()
        headerView.isEnableList = section == 0
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard indexPath.section == 0 else { return }
        let warehouseId = listData.canSelectList[indexPath.row].erpWarehouseId
        
        if selectedIdSet.contains(warehouseId) {
            selectedIdSet.remove(warehouseId)
        } else {
            selectedIdSet.insert(warehouseId)
        }
        tableView.reloadData()
        
    }
    
}
