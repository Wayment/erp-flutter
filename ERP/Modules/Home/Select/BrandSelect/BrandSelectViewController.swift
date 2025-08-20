//
//  BrandSelectViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

typealias SingleChoiceBrandCompletion = ((_ brand: GoodsBrandModel) -> ())
typealias MultiChoiceBrandCompletion = ((_ brandList: [GoodsBrandModel]) -> ())

class BrandSelectViewController: BaseViewController {
    
    var singleChoiceBrandBlock: SingleChoiceBrandCompletion?
    var mulitChoiceBrandBlock: MultiChoiceBrandCompletion?
    
    var isMulti: Bool = false
    var selectedIdSet: Set<Int> = []

    private var sectionList: [BrandSelectSectionViewModel] = []
    private var dataList: [GoodsBrandModel] = []
    private var hotSectionModel: BrandSelectSectionViewModel?
    
    private lazy var searchView: SearchTextView = {
        let view = SearchTextView()
        view.placeholder = "请输入品牌关键词"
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
        tableView.rd.register(reusableCell: BrandSelectViewCell.self)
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
    
    private lazy var indexView: IndexesView = {
        let view = IndexesView()
        view.selectHandler = {[weak self] (item, index) in
            self?.tableView.scrollToRow(at: IndexPath(row: 0, section: index), at: .top, animated: true)
        }
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadHotData()
    }

}

private extension BrandSelectViewController {
    func setupUI() {
        title = "品牌"
        view.addSubview(searchView)
        view.addSubview(tableView)
        view.addSubview(indexView)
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
        indexView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalToSuperview()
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
        var selectedList: [GoodsBrandModel] = []
        sectionList.forEach { section in
            section.list.forEach { brand in
                if selectedIdSet.contains(brand.brand.erpBrandId) {
                    selectedList.append(brand.brand)
                }
            }
        }
        mulitChoiceBrandBlock?(selectedList)
        navigationController?.popViewController(animated: true)
    }
    
    func loadData() {
        let searchText = searchView.searchText
        tableView.updateAskPage(isMore: false)
        APICommonData.brandList(searchText, isHot: false).subscribe {[weak self] list in
            guard let self = self else { return }
            self.buildSectionData(list)
            self.tableView.updateRefreshState(isMore: false, listSize: 1)
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.tableView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
    
    func loadHotData() {
        APICommonData.brandList(nil, isHot: true).subscribe {[weak self] list in
            let modelList = list.map({ BrandSelectViewModel(brand: $0) })
            let sectionModel = BrandSelectSectionViewModel(firstChar: "☆", list: modelList)
            sectionModel.isHot = true
            self?.hotSectionModel = sectionModel
            self?.loadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func buildSectionData(_ list: [GoodsBrandModel]) {
        let viewModelList = list.map({ BrandSelectViewModel(brand: $0) })
        let sortList = viewModelList.sorted { name1, name2 in
            return name1.nameFirstCharacter < name2.nameFirstCharacter
        }
        sectionList = []
        if let hotSectionModel, hotSectionModel.list.count > 0 {
            sectionList.append(hotSectionModel)
        }
        sortList.forEach { viewModel in
            if let lastSection = sectionList.last, lastSection.firstChar == viewModel.nameFirstCharacter {
                lastSection.list.append(viewModel)
            } else {
                let section = BrandSelectSectionViewModel(firstChar: viewModel.nameFirstCharacter, list: [viewModel])
                sectionList.append(section)
            }
        }
        // 把#移到最后一组
        if let lastIndex = sectionList.firstIndex(where: { $0.isShouldLast }) {
            let lastSection = sectionList[lastIndex]
            sectionList.remove(at: lastIndex)
            sectionList.append(lastSection)
        }
        
        indexView.items = sectionList.map({ IndexesView.Item(title: String($0.firstChar)) })
        
        self.tableView.reloadData()
        
    }
}


extension BrandSelectViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return sectionList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        let sectionModel = sectionList[section]
        return sectionModel.list.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: BrandSelectViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        let sectionModel = sectionList[indexPath.section]
        let model = sectionModel.list[indexPath.row]
        cell.model = model
        cell.isCustomSelected = selectedIdSet.contains(model.brand.erpBrandId)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 36
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = BrandSelectSectionView()
        let sectionModel = sectionList[section]
        if sectionModel.isHot {
            headerView.title = "☆常用品牌"
        } else {
            headerView.title = String(sectionModel.firstChar)
        }
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let sectionModel = sectionList[indexPath.section]
        let model = sectionModel.list[indexPath.row]
        guard isMulti else {
            singleChoiceBrandBlock?(model.brand)
            navigationController?.popViewController(animated: true)
            return
        }
        
        if selectedIdSet.contains(model.brand.erpBrandId) {
            selectedIdSet.remove(model.brand.erpBrandId)
        } else {
            selectedIdSet.insert(model.brand.erpBrandId)
        }
        tableView.reloadData()
    }
    
}
