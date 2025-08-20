//
//  WarehouseSelectViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

typealias SingleChoiceWarehouseCompletion = ((_ model: WarehouseModel) -> ())

class WarehouseSelectViewController: BaseViewController {
    
    var singleChoiceWarehouseBlock: SingleChoiceWarehouseCompletion?
    
    private var dataList: [WarehouseModel] = []
    
    private lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入商品关键词/编号/货编"
        view.mk.setTopLine(color: .lineae)
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var tableView: RefreshTableView = {
        let tableView = RefreshTableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: WarehouseSelectViewCell.self)
        tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: ScreenHelper.safeBottomMargin, right: 0)
        tableView.backgroundColor = .clear
        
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
        loadData(isMore: false)
    }

}

private extension WarehouseSelectViewController {
    func setupUI() {
        title = "仓库"
        view.addSubview(searchView)
        view.addSubview(tableView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
    }

    func setupBind() {
        searchView.editingDidEndRelay.subscribe {[weak self] _ in
            self?.loadData(isMore: false)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadData(isMore: Bool) {
        let searchText = searchView.searchText
        tableView.updateAskPage(isMore: isMore)
        APIWarehouse.list(page: tableView.askPage,
                          orderType: nil,
                          isAsc: nil,
                          searchName: searchText).subscribe {[weak self] list in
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
}

extension WarehouseSelectViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: WarehouseSelectViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 36
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = BrandSelectSectionView()
        headerView.title = "全部仓库"
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        singleChoiceWarehouseBlock?(dataList[indexPath.row])
        navigationController?.popViewController(animated: true)
    }
    
}
