//
//  GoodsListSheetInfoViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit

enum GoodsListSheetInfoType: Int {
    case stock
    case stockCost
    case history

    var title: String {
        switch self {
        case .stock:        return "库存量"
        case .stockCost:    return "库存成本"
        case .history:      return "历史总量"
        }
    }
}

class GoodsListSheetInfoViewController: TitleSheetViewController {
    
    private var infoType: GoodsListSheetInfoType
    private var dataList: [GoodsListStatisticsValueModel] = []
    var statisticsModel: GoodsListStatisticsModel?

    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 44
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: GoodsListSheetInfoViewCell.self)
        tableView.isUserInteractionEnabled = false
        return tableView
    }()
    
    init(infoType: GoodsListSheetInfoType) {
        self.infoType = infoType
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension GoodsListSheetInfoViewController {
    func setupUI() {
        titleLabel.text = infoType.title
        contentView.mk.setTopLine(color: .lineae, top: 62)
        contentView.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.top.equalTo(63)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin-12)
        }
        
        guard let statisticsModel else { return }
        switch infoType {
        case .stock:
            let firstModel = GoodsListStatisticsValueModel(label: infoType.title, value: "\(statisticsModel.storeNum)", isKeyMark: true)
            dataList.append(firstModel)
            dataList.append(contentsOf: statisticsModel.storeList)
        case .stockCost:
            let firstModel = GoodsListStatisticsValueModel(label: infoType.title, value: "\(statisticsModel.costTotal.dollorString())", isKeyMark: true)
            dataList.append(firstModel)
            var costList = statisticsModel.costList
            for (index, item) in costList.enumerated() {
                if let doubleValue = Double(item.value) {
                    costList[index].value = doubleValue.dollorString()
                }
            }
            dataList.append(contentsOf: costList)
        case .history:
            let firstModel = GoodsListStatisticsValueModel(label: infoType.title, value: "\(statisticsModel.hisStoreNum)", isKeyMark: true)
            let secondModel = GoodsListStatisticsValueModel(label: "在库数量", value: "\(statisticsModel.storeNum)")
            let thirdModel = GoodsListStatisticsValueModel(label: "预定数量", value: "\(statisticsModel.lockStoreNum)")
            let forthModel = GoodsListStatisticsValueModel(label: "销售数量", value: "\(statisticsModel.salesStoreNum)")
            let fiveModel = GoodsListStatisticsValueModel(label: "其他出库", value: "\(statisticsModel.returnStoreNum)")
            dataList.append(firstModel)
            dataList.append(secondModel)
            dataList.append(thirdModel)
            dataList.append(forthModel)
            dataList.append(fiveModel)
        }
        
        let contentHeight = ScreenHelper.safeBottomMargin+12+62+44*dataList.count.cgFloat
        contentView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(contentHeight)
        }
    }

    func setupBind() {
    
    }
}

extension GoodsListSheetInfoViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: GoodsListSheetInfoViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
        cell.infoType = infoType
        cell.model = dataList[indexPath.row]
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
}
