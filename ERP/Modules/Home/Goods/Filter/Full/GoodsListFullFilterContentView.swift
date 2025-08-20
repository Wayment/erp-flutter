//
//  GoodsListFullFilterContentView.swift
//  ERP
//
//  Created by wyman on 2025/3/31.
//

import UIKit
import MarkhorKit
import SwiftDate

class GoodsListFullFilterContentView: AutoLayoutScrollView {
    
    var isHiddenStatus: Bool = false {
        didSet {
            statusViewCell.isHidden = true
            customLayoutScrollView()
        }
    }
    
    private let originFilterBody: GoodsListFilterBody
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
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
    private lazy var statusViewCell: GoodsListFullFilterTagsViewCell = {
        let view = GoodsListFullFilterTagsViewCell(filterType: .goodsStatus, superScrollView: self)
        return view
    }()
    
    private lazy var importerViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .importer)
        view.isJustSingle = true
        return view
    }()
    private lazy var promoterViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .promoter)
        return view
    }()
    private lazy var recyclerViewCell: GoodsListFullFilterStaffViewCell = {
        let view = GoodsListFullFilterStaffViewCell(filterType: .recycler)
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
    
    init(originFilterBody: GoodsListFilterBody) {
        self.originFilterBody = originFilterBody
        super.init(frame: CGRectMake(0, 0, 300, ScreenHelper.maxLength))
        setupUI()
        setOriginFilterBody()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setOriginFilterBody() {
        putWarehouseTimeViewCell.beginDate = originFilterBody.paramsBeginStorageTime
        putWarehouseTimeViewCell.endDate = originFilterBody.paramsEndStorageTime

        arrivalTimeViewCell.beginDate = originFilterBody.paramsBeginArrivalTime
        arrivalTimeViewCell.endDate = originFilterBody.paramsEndArrivalTime
        
        putawayTimeViewCell.beginDate = originFilterBody.paramsBeginPutOnTime
        putawayTimeViewCell.endDate = originFilterBody.paramsEndPutOnTime

        brandViewCell.defalutSelectedIdsString = originFilterBody.erpBrandIds
        categoryViewCell.defalutSelectedIdsString = originFilterBody.erpCategoryIds
        sourceViewCell.defalutSelectedIdsString = originFilterBody.productSource
        statusViewCell.defalutSelectedIdsString = originFilterBody.status
        
        importerViewCell.selectedStaffList = originFilterBody.importerList
        promoterViewCell.selectedStaffList = originFilterBody.promoterList
        recyclerViewCell.selectedStaffList = originFilterBody.recyclerList
        customerViewCell.selectedStaffList = originFilterBody.customerList

        consumerNameViewCell.textValue = originFilterBody.customerName
        consumerPhoneViewCell.textValue = originFilterBody.customerMobile

        typeViewCell.defalutSelectedIdsString = originFilterBody.productType
        finessViewCell.defalutSelectedIdsString = originFilterBody.fineness

    }
    
    func resetFilter() {
        putWarehouseTimeViewCell.clearSelected()
        arrivalTimeViewCell.clearSelected()
        putawayTimeViewCell.clearSelected()
        
        brandViewCell.clearSelected()
        categoryViewCell.clearSelected()
        sourceViewCell.clearSelected()
        statusViewCell.clearSelected()
        
        importerViewCell.clearSelected()
        promoterViewCell.clearSelected()
        recyclerViewCell.clearSelected()
        customerViewCell.clearSelected()

        consumerNameViewCell.clearSelected()
        consumerPhoneViewCell.clearSelected()
        
        typeViewCell.clearSelected()
        finessViewCell.clearSelected()
    }
    
    func getFilterBody() -> GoodsListFilterBody {
        var body = originFilterBody
        body.paramsBeginStorageTime = putWarehouseTimeViewCell.beginDate
        body.paramsEndStorageTime = putWarehouseTimeViewCell.endDate
        
        body.paramsBeginArrivalTime = arrivalTimeViewCell.beginDate
        body.paramsEndArrivalTime = arrivalTimeViewCell.endDate
        
        body.paramsBeginPutOnTime = putawayTimeViewCell.beginDate
        body.paramsEndPutOnTime = putawayTimeViewCell.endDate
        
        
        body.erpBrandIds = brandViewCell.selectedDictValueIds
        body.erpCategoryIds = categoryViewCell.selectedDictValueIds
        body.productSource = sourceViewCell.selectedDictValueIds
        body.status = statusViewCell.selectedDictValueIds
        
        body.importerList = importerViewCell.selectedStaffList
        body.promoterList = promoterViewCell.selectedStaffList
        body.recyclerList = recyclerViewCell.selectedStaffList
        body.customerList = customerViewCell.selectedStaffList
        
        
        body.customerName = consumerNameViewCell.textValue
        body.customerMobile = consumerPhoneViewCell.textValue
        
        body.productType = typeViewCell.selectedDictValueIds
        body.fineness = finessViewCell.selectedDictValueIds
        
        return body
    }

}

private extension GoodsListFullFilterContentView {
    func setupUI() {
        alwaysBounceVertical = true
        showsVerticalScrollIndicator = false
        contentInset = UIEdgeInsets(top: ScreenHelper.statusBarHeight, left: 0, bottom: 0, right: 0)
        
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(putWarehouseTimeViewCell)
        stackView.addArrangedSubview(arrivalTimeViewCell)
        stackView.addArrangedSubview(putawayTimeViewCell)
        stackView.addArrangedSubview(brandViewCell)
        stackView.addArrangedSubview(categoryViewCell)
        stackView.addArrangedSubview(sourceViewCell)
        stackView.addArrangedSubview(statusViewCell)
        
        stackView.addArrangedSubview(importerViewCell)
        stackView.addArrangedSubview(promoterViewCell)
        stackView.addArrangedSubview(recyclerViewCell)
        stackView.addArrangedSubview(customerViewCell)
        stackView.addArrangedSubview(consumerNameViewCell)
        stackView.addArrangedSubview(consumerPhoneViewCell)
        stackView.addArrangedSubview(typeViewCell)
        stackView.addArrangedSubview(finessViewCell)

        customLayoutScrollView()
    }
}
