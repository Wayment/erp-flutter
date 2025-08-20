//
//  OrderListFullFilterContentView.swift
//  ERP
//
//  Created by wyman on 2025/4/12.
//

import UIKit
import MarkhorKit
import SwiftDate

class OrderListFullFilterContentView: AutoLayoutScrollView {
    
    private let originFilterBody: OrderListFilterBody
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    private lazy var saleTimeViewCell: GoodsListFullFilterTimeViewCell = {
        let view = GoodsListFullFilterTimeViewCell(filterType: .saleTime)
        view.isHiddenSectionButton = true
        return view
    }()
    private lazy var putWarehouseTimeViewCell: GoodsListFullFilterTimeViewCell = {
        let view = GoodsListFullFilterTimeViewCell(filterType: .putWarehouseTime)
        return view
    }()
    private lazy var arrivalTimeViewCell: GoodsListFullFilterTimeViewCell = {
        let view = GoodsListFullFilterTimeViewCell(filterType: .arrivalTime)
        return view
    }()
    private lazy var putawayTimeViewCell: GoodsListFullFilterTimeViewCell = {
        let view = GoodsListFullFilterTimeViewCell(filterType: .putawayTime)
        return view
    }()
    private lazy var brandViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .brand, superScrollView: self)
        return view
    }()
    private lazy var categoryViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .category, superScrollView: self)
        return view
    }()
    private lazy var sourceViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .source, superScrollView: self)
        return view
    }()
    private lazy var salesChannelViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .salesChannel, superScrollView: self)
        view.isSingleSelect = true
        return view
    }()
    private lazy var salesTypeViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .salesType, superScrollView: self)
        view.isSingleSelect = true
        return view
    }()
    
    private lazy var salerViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .saler)
        return view
    }()
    private lazy var promoterViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .promoter)
        return view
    }()
    private lazy var importerViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .importer)
        return view
    }()
    private lazy var customerViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .customer)
        return view
    }()
    
    private lazy var consumerNameViewCell: GoodsListFullFilterInputViewCell = {
        let view = GoodsListFullFilterInputViewCell(filterType: .consumerName)
        return view
    }()
    
    private lazy var consumerPhoneViewCell: GoodsListFullFilterInputViewCell = {
        let view = GoodsListFullFilterInputViewCell(filterType: .consumerPhone)
        return view
    }()
    
    private lazy var typeViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .goodsType, superScrollView: self)
        view.isSingleSelect = true
        return view
    }()
    private lazy var finessViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .goodsLevel, superScrollView: self)
        return view
    }()
    
    init(originFilterBody: OrderListFilterBody) {
        self.originFilterBody = originFilterBody
        super.init(frame: CGRectMake(0, 0, 300, ScreenHelper.maxLength))
        setupUI()
        setOriginFilterBody()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setOriginFilterBody() {
        saleTimeViewCell.beginDate = originFilterBody.salesTimeBegin
        saleTimeViewCell.endDate = originFilterBody.salesTimeEnd
        
        putWarehouseTimeViewCell.beginDate = originFilterBody.storageTimeBegin
        putWarehouseTimeViewCell.endDate = originFilterBody.storageTimeEnd

        arrivalTimeViewCell.beginDate = originFilterBody.arrivalTimeBegin
        arrivalTimeViewCell.endDate = originFilterBody.arrivalTimeEnd
        
        putawayTimeViewCell.beginDate = originFilterBody.putOnTimeTimeBegin
        putawayTimeViewCell.endDate = originFilterBody.putOnTimeTimeEnd

        brandViewCell.defalutSelectedIdsString = originFilterBody.erpBrandIds
        categoryViewCell.defalutSelectedIdsString = originFilterBody.erpCategoryIds
        sourceViewCell.defalutSelectedIdsString = originFilterBody.productSource
        salesChannelViewCell.defalutSelectedIdsString = originFilterBody.salesChannel
        salesTypeViewCell.defalutSelectedIdsString = originFilterBody.salesType

        salerViewCell.selectedStaffList = originFilterBody.salesList
        promoterViewCell.selectedStaffList = originFilterBody.promoterList
        importerViewCell.selectedStaffList = originFilterBody.importList
        customerViewCell.selectedStaffList = originFilterBody.customerList

        consumerNameViewCell.textValue = originFilterBody.customerName
        consumerPhoneViewCell.textValue = originFilterBody.customerMobile

        typeViewCell.defalutSelectedIdsString = originFilterBody.productType
        finessViewCell.defalutSelectedIdsString = originFilterBody.fineness

    }
    
    func resetFilter() {
        saleTimeViewCell.clearSelected()
        putWarehouseTimeViewCell.clearSelected()
        arrivalTimeViewCell.clearSelected()
        putawayTimeViewCell.clearSelected()
        
        brandViewCell.clearSelected()
        categoryViewCell.clearSelected()
        sourceViewCell.clearSelected()
        salesChannelViewCell.clearSelected()
        salesTypeViewCell.clearSelected()

        salerViewCell.clearSelected()
        promoterViewCell.clearSelected()
        importerViewCell.clearSelected()
        customerViewCell.clearSelected()

        consumerNameViewCell.clearSelected()
        consumerPhoneViewCell.clearSelected()
        
        typeViewCell.clearSelected()
        finessViewCell.clearSelected()
    }
    
    func getFilterBody() -> OrderListFilterBody {
        var body = OrderListFilterBody()
        
        body.salesTimeBegin = saleTimeViewCell.beginDate
        body.salesTimeEnd = saleTimeViewCell.endDate

        body.storageTimeBegin = putWarehouseTimeViewCell.beginDate
        body.storageTimeEnd = putWarehouseTimeViewCell.endDate
        
        body.arrivalTimeBegin = arrivalTimeViewCell.beginDate
        body.arrivalTimeEnd = arrivalTimeViewCell.endDate
        
        body.putOnTimeTimeBegin = putawayTimeViewCell.beginDate
        body.putOnTimeTimeEnd = putawayTimeViewCell.endDate
        
        
        body.erpBrandIds = brandViewCell.selectedDictValueIds
        body.erpCategoryIds = categoryViewCell.selectedDictValueIds
        body.productSource = sourceViewCell.selectedDictValueIds
        body.salesChannel = salesChannelViewCell.selectedDictValueIds
        body.salesType = salesTypeViewCell.selectedDictValueIds
        
        body.salesList = salerViewCell.selectedStaffList
        body.promoterList = promoterViewCell.selectedStaffList
        body.importList = importerViewCell.selectedStaffList
        body.customerList = customerViewCell.selectedStaffList
        
        body.customerName = consumerNameViewCell.textValue
        body.customerMobile = consumerPhoneViewCell.textValue
        
        body.productType = typeViewCell.selectedDictValueIds
        body.fineness = finessViewCell.selectedDictValueIds
        
        return body
    }

}

private extension OrderListFullFilterContentView {
    func setupUI() {
        alwaysBounceVertical = true
        contentInset = UIEdgeInsets(top: ScreenHelper.statusBarHeight, left: 0, bottom: 0, right: 0)
        
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(saleTimeViewCell)
        stackView.addArrangedSubview(putWarehouseTimeViewCell)
        stackView.addArrangedSubview(arrivalTimeViewCell)
        stackView.addArrangedSubview(putawayTimeViewCell)
        
        stackView.addArrangedSubview(brandViewCell)
        stackView.addArrangedSubview(categoryViewCell)
        stackView.addArrangedSubview(sourceViewCell)
        stackView.addArrangedSubview(salesChannelViewCell)
        stackView.addArrangedSubview(salesTypeViewCell)
        
        stackView.addArrangedSubview(salerViewCell)
        stackView.addArrangedSubview(promoterViewCell)
        stackView.addArrangedSubview(importerViewCell)
        stackView.addArrangedSubview(customerViewCell)
        
        stackView.addArrangedSubview(consumerNameViewCell)
        stackView.addArrangedSubview(consumerPhoneViewCell)
        stackView.addArrangedSubview(typeViewCell)
        stackView.addArrangedSubview(finessViewCell)

        customLayoutScrollView()
    }
}
