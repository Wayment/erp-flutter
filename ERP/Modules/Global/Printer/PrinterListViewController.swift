//
//  PrinterListViewController.swift
//  Brother Print SDK Demo
//
//  Created by Brother Industries, Ltd. on 2023/1/10.
//

import BRLMPrinterKit
import SwiftUI
import UIKit
import MarkhorKit

class PrinterListViewController: TitleSheetViewController {
    
    typealias PrinterSelectCompletion = ((_ printer: PrinterItemData) -> ())
    var selectCompletion: PrinterSelectCompletion?
    
    private lazy var dataSource: PrinterListViewModel = {
        let data = PrinterListViewModel()
        data.setChannelType(type: .network)
        return data
    }()
    
    
    private var dataList: [DiscoveredPrinterInfo] = []
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 46
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: PrinterListViewCell.self)
        return tableView
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard isFirstDidAppear else { return }
        refreshList()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        dataSource.stopSearch()
    }
    
    func setupUI() {
        titleLabel.text = "搜索打印机"
        let item = UIBarButtonItem(barButtonSystemItem: .refresh, target: self, action: #selector(self.refreshList))
        self.navigationItem.rightBarButtonItem = item
        contentView.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.top.equalTo(60)
            make.left.bottom.right.equalToSuperview()
        }
    }

    @objc func refreshList() {
        if !dataSource.isSearching {
            ToastManager.showLoading()
            self.dataSource.startSearch(callback: { (list, error) in
                ToastManager.hideLoading()
                self.searchIsEnd(list: list, error: error)
            })
        }
    }

    private func searchIsEnd(list: [DiscoveredPrinterInfo], error: String?) {
        dataList = list
        tableView.reloadData()
    }
    
    static func selectList(completion: @escaping PrinterSelectCompletion) {
        let vc = PrinterListViewController()
        vc.selectCompletion = completion
        vc.customBottomShow()
    }
}

extension PrinterListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: PrinterListViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let model = dataList[indexPath.row]
        connectPrinter(item: model)

    }
    
}

extension PrinterListViewController {
    
    func connectPrinter(item: DiscoveredPrinterInfo) {
        DDLogDebug("选择打印机:\(item.printerItemData.channelInfo)")
        let info = item
        let models = info.getListOfWhatPrinterModel()
        if (models.count) >= 2 {
            let alert = UIAlertController(title: "请确认打印机",
                                          message: "", preferredStyle: UIAlertController.Style.alert)
            models.forEach {
                let model = $0
                alert.addAction(UIAlertAction(title: model.rawValue, style: UIAlertAction.Style.default, handler: { _ in
                    info.printerItemData.determinedModel = model
                    self.customDismiss {[weak self] in
                        self?.selectCompletion?(info.printerItemData)
                    }
                }))
            }
        } else {
            info.printerItemData.determinedModel = models.first
            customDismiss {[weak self] in
                self?.selectCompletion?(info.printerItemData)
            }
        }
        

    }
    
}
