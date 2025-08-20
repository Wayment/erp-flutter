//
//  OrderListSheetInfoViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

enum OrderListSheetInfoType: Int {
    case orderCount
    case salesAmount
    case goodsAmount
    case profitAmount

    var title: String {
        switch self {
        case .orderCount:          return "出库单数量"
        case .salesAmount:         return "出库单金额"
        case .goodsAmount:         return "出库单商品"
        case .profitAmount:        return "出库单利润金额"
        }
    }
}

class OrderListSheetInfoViewController: TitleSheetViewController {
    
    private let infoType: OrderListSheetInfoType
    
    private let orderStatis: OrderStatisModel
    
    private var dataList: [OrderListSheetInfoViewModel] = []
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 52
        tableView.separatorStyle = .none
        tableView.rd.register(reusableCell: OrderListSheetInfoViewCell.self)
        tableView.rd.register(reusableCell: OrderListSheetInfoMultiViewCell.self)
        tableView.rd.register(reusableCell: OrderListSheetInfoThreeViewCell.self)
        tableView.rd.register(reusableCell: OrderListSheetInfoFourViewCell.self)
        tableView.isUserInteractionEnabled = false
        return tableView
    }()
    
    init(infoType: OrderListSheetInfoType, orderStatis: OrderStatisModel) {
        self.infoType = infoType
        self.orderStatis = orderStatis
        super.init(nibName: nil, bundle: nil)
        self.buildData(orderStatis)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

}

private extension OrderListSheetInfoViewController {
    func setupUI() {
        titleLabel.text = infoType.title
        contentView.mk.setTopLine(color: .lineae, top: 62)
        contentView.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.top.equalTo(63)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin)
        }
    }
    
    func buildData(_ orderStatis: OrderStatisModel) {
        switch infoType {
        case .orderCount:
            dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: "总出库单数量", value: "\(orderStatis.orderNum)"))
            for item in orderStatis.saleTypeList {
                dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: item.displayLabel, value: "\(item.orderNum)"))
            }
            
        case .salesAmount:
            dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: "总出库单金额", value: "￥\(orderStatis.orderAmout.dollorString())"))
            for item in orderStatis.saleTypeList {
                dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: item.displayLabel, value: "￥\(item.orderAmout.dollorString())"))
            }
            var multiChilds: [OrderListSheetInfoViewModel] = []
            for item in orderStatis.channelList {
                multiChilds.append(OrderListSheetInfoViewModel(viewType: .single, name: item.displayLabel, value: "￥\(item.orderAmout.dollorString())"))
            }
            dataList.append(OrderListSheetInfoViewModel(viewType: .multi, name: "渠道金额拆解", value: nil , childs: multiChilds))
            
        case .goodsAmount:
            dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: "总出库单金额", value: "\(orderStatis.productNum)"))
            for item in orderStatis.saleTypeList {
                dataList.append(OrderListSheetInfoViewModel(viewType: .single, name: item.displayLabel, value: "\(item.productNum)"))
            }
            var multiChilds: [OrderListSheetInfoViewModel] = []
            for item in orderStatis.channelList {
                multiChilds.append(OrderListSheetInfoViewModel(viewType: .single, name: item.displayLabel, value: "\(item.productNum)"))
            }
            dataList.append(OrderListSheetInfoViewModel(viewType: .multi, name: "渠道商品数拆解", value: nil, childs: multiChilds))
            
        case .profitAmount:
            var totalItem = OrderListSheetInfoViewModel(viewType: .three, name: "总利润")
            let grossMargin = OrderListSheetInfoViewModel(viewType: .single, name: "总利润金额", value: "￥\(orderStatis.grossMargin.dollorString())")
            let orderAmout = OrderListSheetInfoViewModel(viewType: .single, name: "销售金额", value: "￥\(orderStatis.orderAmout.dollorString())")
            let costPrice = OrderListSheetInfoViewModel(viewType: .single, name: "销售成本", value: "￥\(orderStatis.costPrice.dollorString())")
            totalItem.childs = [grossMargin, orderAmout, costPrice]
            dataList.append(totalItem)

            orderStatis.saleTypeList.forEach { model in
                var item = OrderListSheetInfoViewModel(viewType: .three, name: model.displayLabel)
                let grossMargin = OrderListSheetInfoViewModel(viewType: .single, name: "总利润金额", value: "￥\(model.grossMargin.dollorString())")
                let orderAmout = OrderListSheetInfoViewModel(viewType: .single, name: "销售金额", value: "￥\(model.orderAmout.dollorString())")
                let costPrice = OrderListSheetInfoViewModel(viewType: .single, name: "销售成本", value: "￥\(model.costPrice.dollorString())")
                item.childs = [grossMargin, orderAmout, costPrice]
                dataList.append(item)
            }
            
            for (index, channel) in orderStatis.channelList.enumerated() {
                var item = OrderListSheetInfoViewModel(viewType: .four, name: channel.displayLabel)
                if index == 0 {
                    item.sectionTitle = "利润拆解"
                }
                let grossMargin = OrderListSheetInfoViewModel(viewType: .single, name: "利润", value: "￥\(channel.grossMargin.dollorString())")
                let orderAmout = OrderListSheetInfoViewModel(viewType: .single, name: "销售金额", value: "￥\(channel.orderAmout.dollorString())")
                let costPrice = OrderListSheetInfoViewModel(viewType: .single, name: "销售成本", value: "￥\(channel.costPrice.dollorString())")
                let marginProfit = OrderListSheetInfoViewModel(viewType: .single, name: "利润率", value: "\(channel.marginProfit)")
                item.childs = [grossMargin, orderAmout, costPrice, marginProfit]
                dataList.append(item)
            }

        }
        tableView.reloadData()
        
        var totalHeight: CGFloat = 63+ScreenHelper.safeBottomMargin
        for item in dataList {
            switch item.viewType {
            case .single:
                totalHeight += 52
            case .multi:
                totalHeight += OrderListSheetInfoMultiViewCell.cellHeight(item.childs?.count ?? 0)
            case .three, .four:
                totalHeight += OrderListSheetInfoMultiViewCell.cellHeight(4)
            }
        }
        if totalHeight > ScreenHelper.maxLength*0.8 {
            totalHeight = ScreenHelper.maxLength*0.8
            tableView.isUserInteractionEnabled = true
        }
        contentHeight = totalHeight
    }

}

extension OrderListSheetInfoViewController: UITableViewDataSource, UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        dataList.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let model = dataList[indexPath.section]
        switch model.viewType {
        case .single:
            let cell: OrderListSheetInfoViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.section]
            return cell
        case .multi:
            let cell: OrderListSheetInfoMultiViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.section]
            return cell
        case .three:
            let cell: OrderListSheetInfoThreeViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.section]
            return cell
        case .four:
            let cell: OrderListSheetInfoFourViewCell = tableView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.section]
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let model = dataList[indexPath.section]
        switch model.viewType {
        case .single:
            return 52
        case .multi:
            return OrderListSheetInfoMultiViewCell.cellHeight(model.childs?.count ?? 0)
        case .three, .four:
            return OrderListSheetInfoMultiViewCell.cellHeight(4)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        let model = dataList[section]
        if let _ = model.sectionTitle {
            return 44
        }
        return 0.01
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let model = dataList[section]
        guard let title = model.sectionTitle else { return nil }
        let sectionView = OrderListSheetInfoSectionView()
        sectionView.titleLabel.text = title
        return sectionView
    }
    
}
