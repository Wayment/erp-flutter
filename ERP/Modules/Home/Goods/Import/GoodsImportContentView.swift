//
//  GoodsImportContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportContentView: AutoLayoutScrollView {
    
    var editDetail: GoodsModel? {
        didSet {
            guard let detail = editDetail else { return }
            
            imageItemView.originDataList = detail.erpProductImageList.filter({ !$0.isVideo })
            if let videoItem = detail.erpProductImageList.filter({ $0.isVideo }).first {
                videoItemView.update(coverUrl: videoItem.imageUrl, videoUrl: videoItem.videoUrl)
            }
            
            //商品信息
            infoItemView.nameItemView.textField.text = detail.productName
            if detail.erpBrandId > 0 {
                let brand = GoodsBrandModel(erpBrandId: detail.erpBrandId, brandName: detail.erpBrandName)
                infoItemView.brandItemView.selectedBrand = brand
            }
            
            if detail.erpCategoryId > 0 {
                var cate = GoodsCategoryModel(erpCategoryId: detail.erpCategoryId, categoryName: detail.erpCategoryName)
                cate.surface = detail.surfaceCategory
                infoItemView.categoryItemView.selectedCategory = cate
            }
            if detail.productSource.count > 0 {
                let sourceLabel = detail.productSourceText
                let source = CommonDictModel(dictLabel: sourceLabel, dictValue: detail.productSource)
                infoItemView.sourceItemView.selectedDictModel = source
            }
            infoItemView.clientNameItemView.textField.text = detail.customerName
            infoItemView.clientPhoneItemView.textField.text = detail.customerMobile
            
            //价格信息
            priceItemView.costItemView.dollorValue = detail.costPrice
            priceItemView.counterlItemView.dollorValue = detail.counterPrice
            priceItemView.salesItemView.dollorValue = detail.salesPrice
            priceItemView.tradeItemView.dollorValue = detail.tradePrice
            
            //仓库信息
            if detail.erpWarehouseId > 0 {
                let ware = WarehouseModel(erpWarehouseId: detail.erpWarehouseId, warehouseName: detail.erpWarehouseName)
                warehouseItemView.saveItemView.selectedWarehouse = ware
            }
            warehouseItemView.arriveItemView.textField.text = detail.arrivalTime
            warehouseItemView.putTimeItemView.textField.text = detail.putOnTime
//            warehouseItemView.putNametemView.selectedStaff = UserManager.shared.userInfo?.user
            warehouseItemView.putNametemView.selectedStaff = UserManager.shared.userInfo?.user
            let putStaff = UserInfoModel(userId: detail.userId, nickName: detail.userName)
            warehouseItemView.putNametemView.selectedStaff = putStaff
            
            /// 多选员工
            if detail.recyclerIds.count > 0 {
                let recyclerIds = detail.recyclerIds.split(separator: ",").compactMap({ Int($0) })
                let userList = recyclerIds.map({ UserInfoModel(userId: $0) })
                warehouseItemView.recyclerItemView.selectedStaffList = userList
                warehouseItemView.recyclerItemView.textField.text = detail.recycler
            }

            if detail.promoterIds.count > 0 {
                let promoterIds = detail.promoterIds.split(separator: ",").compactMap({ Int($0) })
                let userList = promoterIds.map({ UserInfoModel(userId: $0) })
                warehouseItemView.promoterItemView.selectedStaffList = userList
                warehouseItemView.promoterItemView.textField.text = detail.promoter
            }
            
            if detail.customerServiceIds.count > 0 {
                let customerServiceIds = detail.customerServiceIds.split(separator: ",").compactMap({ Int($0) })
                let userList = customerServiceIds.map({ UserInfoModel(userId: $0) })
                warehouseItemView.customerItemView.selectedStaffList = userList
                warehouseItemView.customerItemView.textField.text = detail.customerService
            }
            
            //详细信息
            if detail.productType.count > 0 {
                let type = CommonDictModel(dictLabel: detail.productTypeName, dictValue: detail.productType)
                detailItemView.typeItemView.selectedDictModel = type
            }
            if detail.fineness.count > 0 {
                let fineness = CommonDictModel(dictLabel: detail.finenessStr, dictValue: detail.fineness)
                detailItemView.finenessItemView.selectedDictModel = fineness
            }
            detailItemView.currentSelectedCategory = infoItemView.categoryItemView.selectedCategory
            detailItemView.storeNoItemView.textField.text = detail.storeProductCode
            detailItemView.goodsCountItemView.textField.text = "\(detail.stock)"
            detailItemView.specItemView.textField.text = detail.itemModel
            detailItemView.colorItemView.textField.text = detail.itemColor
            detailItemView.materialsNameItemView.textField.text = detail.material
            detailItemView.surfaceDiameterItemView.textField.text = detail.surfaceDiameter
            detailItemView.surfaceTypeItemView.textField.text = detail.surfaceType
            detailItemView.surfaceShapeItemView.textField.text = detail.surfaceShape
            detailItemView.surfaceColorItemView.textField.text = detail.surfaceColor
            detailItemView.attachmentView.defalutCodeString = detail.erpProductAttachmentCode
            
            remarkItemView.textView.text = detail.remark
            
            // 禁止编辑的选项
            detailItemView.goodsCountItemView.isUserInteractionEnabled = false
//            warehouseItemView.saveItemView.isUserInteractionEnabled = false
        }
    }
    
    func updateWithCopy() {
        warehouseItemView.putNametemView.selectedStaff = UserManager.shared.userInfo?.user
        detailItemView.goodsCountItemView.textField.text = "1"
        detailItemView.goodsCountItemView.isUserInteractionEnabled = true
    }
    
    var draft: GoodsDraftModel? {
        didSet {
            guard let draft else { return }
            let goodsBody = draft.goodsBody
            
            if let erpProductImageList = goodsBody.erpProductImageList {
                imageItemView.productImageList = erpProductImageList.filter({ $0.type == .image })
                if let videoItem = erpProductImageList.filter({ $0.type == .video }).first {
                    videoItemView.update(coverUrl: videoItem.imageUrl, videoUrl: videoItem.videoUrl)
                }
            }

            //商品信息
            infoItemView.nameItemView.textField.text = goodsBody.productName
            if let erpBrandId = goodsBody.erpBrandId, let erpBrandName = goodsBody.erpBrandName {
                let brand = GoodsBrandModel(erpBrandId: erpBrandId, brandName: erpBrandName)
                infoItemView.brandItemView.selectedBrand = brand
            }
            
            if let selectedCategory = draft.selectedCategory {
                infoItemView.categoryItemView.selectedCategory = selectedCategory
            }
            if let selectedProductSource = draft.selectedProductSource {
                infoItemView.sourceItemView.selectedDictModel = selectedProductSource
            }
            infoItemView.clientNameItemView.textField.text = goodsBody.customerName
            infoItemView.clientPhoneItemView.textField.text = goodsBody.customerMobile
            
            //价格信息
            priceItemView.costItemView.dollorValue = goodsBody.costPrice
            priceItemView.counterlItemView.dollorValue = goodsBody.counterPrice
            priceItemView.salesItemView.dollorValue = goodsBody.salesPrice
            priceItemView.tradeItemView.dollorValue = goodsBody.tradePrice
            
            //仓库信息
            if let erpWarehouseId = goodsBody.erpWarehouseId, let erpWarehouseName = goodsBody.erpWarehouseName {
                let ware = WarehouseModel(erpWarehouseId: erpWarehouseId, warehouseName: erpWarehouseName)
                warehouseItemView.saveItemView.selectedWarehouse = ware
            }
            warehouseItemView.arriveItemView.textField.text = goodsBody.arrivalTime
            
            /// 多选员工
            if draft.recyclerStaffList.count > 0 {
                warehouseItemView.recyclerItemView.selectedStaffList = draft.recyclerStaffList
            }

            if draft.promoterStaffList.count > 0 {
                warehouseItemView.promoterItemView.selectedStaffList = draft.promoterStaffList
            }
            
            if draft.customerStaffList.count > 0 {
                warehouseItemView.customerItemView.selectedStaffList = draft.customerStaffList
            }
            
            //详细信息
            if let selectedType = draft.selectedType {
                detailItemView.typeItemView.selectedDictModel = selectedType
            }
            if let selectedFineness = draft.selectedFineness {
                detailItemView.finenessItemView.selectedDictModel = selectedFineness
            }
            
            
            detailItemView.currentSelectedCategory = infoItemView.categoryItemView.selectedCategory
            detailItemView.storeNoItemView.textField.text = goodsBody.storeProductCode
            if let stock = goodsBody.stock {
                detailItemView.goodsCountItemView.textField.text = "\(stock)"
            }
            detailItemView.specItemView.textField.text = goodsBody.itemModel
            detailItemView.colorItemView.textField.text = goodsBody.itemColor
            detailItemView.materialsNameItemView.textField.text = goodsBody.material
            detailItemView.surfaceDiameterItemView.textField.text = goodsBody.surfaceDiameter
            detailItemView.surfaceTypeItemView.textField.text = goodsBody.surfaceType
            detailItemView.surfaceShapeItemView.textField.text = goodsBody.surfaceShape
            detailItemView.surfaceColorItemView.textField.text = goodsBody.surfaceColor
            if let erpProductAttachmentCode = goodsBody.erpProductAttachmentCode {
                detailItemView.attachmentView.defalutCodeString = erpProductAttachmentCode
            }
            
            remarkItemView.textView.text = goodsBody.remark
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack(spacing: 10)
        return view
    }()
    
    private lazy var imageItemView: GoodsImportImageView = {
        let view = GoodsImportImageView()
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var videoItemView: GoodsImportVideoView = {
        let view = GoodsImportVideoView()
        return view
    }()
    
    private lazy var infoItemView: GoodsImportInfoView = {
        let view = GoodsImportInfoView()
        return view
    }()
    
    private lazy var priceItemView: GoodsImportPriceView = {
        let view = GoodsImportPriceView()
        return view
    }()
    
    private lazy var warehouseItemView: GoodsImportWarehouseView = {
        let view = GoodsImportWarehouseView()
        return view
    }()
    
    private lazy var detailItemView: GoodsImportDetailView = {
        let view = GoodsImportDetailView()
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var remarkItemView: GoodsImportRemarkView = {
        let view = GoodsImportRemarkView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupBind()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func getDraft() -> GoodsDraftModel {
        var model = GoodsDraftModel()
        model.goodsBody = getBody()
        model.selectedCategory = infoItemView.categoryItemView.selectedCategory
        model.selectedProductSource = infoItemView.sourceItemView.selectedDictModel
        model.recyclerStaffList = warehouseItemView.recyclerItemView.selectedStaffList
        model.promoterStaffList = warehouseItemView.promoterItemView.selectedStaffList
        model.customerStaffList = warehouseItemView.customerItemView.selectedStaffList
        model.selectedType = detailItemView.typeItemView.selectedDictModel
        model.selectedFineness = detailItemView.finenessItemView.selectedDictModel
        return model
    }
    
    func getBody() -> GoodsBody {
        var body = GoodsBody()
        
        let goodsName = infoItemView.nameItemView.textField.text ?? ""
        
        /// 警示
        imageItemView.isValid = imageItemView.productImageList.count > 0
        infoItemView.nameItemView.isValid = goodsName.count > 0
        infoItemView.brandItemView.isValid = infoItemView.brandItemView.selectedBrand != nil
        infoItemView.categoryItemView.isValid = infoItemView.categoryItemView.selectedCategory != nil
        infoItemView.sourceItemView.isValid = infoItemView.sourceItemView.selectedDictModel != nil
        priceItemView.costItemView.isValid = (priceItemView.costItemView.dollorValue?.count ?? 0) > 0
        warehouseItemView.saveItemView.isValid = warehouseItemView.saveItemView.selectedWarehouse != nil
        warehouseItemView.recyclerItemView.isValid = warehouseItemView.recyclerItemView.selectedStaffList.count > 0
        detailItemView.storeNoItemView.isValid = (detailItemView.storeNoItemView.textField.text?.count ?? 0) > 0
        
        
        var imageList = imageItemView.productImageList
        if let videoBody = videoItemView.videoBody {
            imageList.append(videoBody)
        }
        body.erpProductImageList = imageList
        
        // 商品信息
        body.productName = goodsName
        let brand = infoItemView.brandItemView.selectedBrand
        body.erpBrandId = brand?.erpBrandId
        body.erpBrandName = brand?.brandName
        
        let category = infoItemView.categoryItemView.selectedCategory
        body.erpCategoryId = category?.erpCategoryId
        body.erpCategoryName = category?.categoryName
        
        let from = infoItemView.sourceItemView.selectedDictModel
        body.productSource = from?.dictValue

        body.customerName = infoItemView.clientNameItemView.textField.text
        body.customerMobile = infoItemView.clientPhoneItemView.textField.text
        
        // 价格信息
        let costPrice = priceItemView.costItemView.dollorValue
        body.costPrice = costPrice
        body.counterPrice = priceItemView.counterlItemView.dollorValue
        body.salesPrice = priceItemView.salesItemView.dollorValue
        body.tradePrice = priceItemView.tradeItemView.dollorValue
        
        // 仓库信息
        let warehouse = warehouseItemView.saveItemView.selectedWarehouse
        body.erpWarehouseId = warehouse?.erpWarehouseId
        body.erpWarehouseName = warehouse?.warehouseName
        
        body.arrivalTime = warehouseItemView.arriveItemView.textField.text
        body.storageTime = warehouseItemView.putTimeItemView.textField.text
        body.userId = warehouseItemView.putNametemView.selectedStaff?.userId
        if let recyclerIds = warehouseItemView.recyclerItemView.selectedStaffListIds {
            body.recyclerIds = "\(recyclerIds)"
        }
        if let promoterIds = warehouseItemView.promoterItemView.selectedStaffListIds {
            body.promoterIds = "\(promoterIds)"
        }
        if let customerServiceIds = warehouseItemView.customerItemView.selectedStaffListIds {
            body.customerServiceIds = "\(customerServiceIds)"
        }

        // 详细信息
        if let type = detailItemView.typeItemView.selectedDictModel {
            body.productType = type.dictValue
        }
        if let level = detailItemView.finenessItemView.selectedDictModel {
            body.fineness = level.dictValue
        }
        
        let pCode = detailItemView.storeNoItemView.textField.text
        body.storeProductCode = pCode
        
        if let countText = detailItemView.goodsCountItemView.textField.text {
            body.stock = Int(countText)
        }
        if let text = detailItemView.specItemView.textField.text {
            body.itemModel = text
        }
        if let text = detailItemView.colorItemView.textField.text {
            body.itemColor = text
        }
        if let text = detailItemView.materialsNameItemView.textField.text {
            body.material = text
        }
        
        if let text = detailItemView.surfaceColorItemView.textField.text {
            body.surfaceColor = text
        }
        if let text = detailItemView.surfaceDiameterItemView.textField.text {
            body.surfaceDiameter = text
        }
        if let text = detailItemView.surfaceShapeItemView.textField.text {
            body.surfaceShape = text
        }
        if let text = detailItemView.surfaceTypeItemView.textField.text {
            body.surfaceType = text
        }
        
        body.erpProductAttachmentCode = detailItemView.attachmentView.selectedDictValues.joined(separator: ",")
        
        if let remark = remarkItemView.textView.text {
            body.remark = remark
        }

        return body
    }
    
}

private extension GoodsImportContentView {
    func setupUI() {
        backgroundColor = .tf9
        alwaysBounceVertical = true
        contentInset = UIEdgeInsets(top: 10, left: 0, bottom: 10, right: 0)
        
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(imageItemView)
        stackView.addArrangedSubview(videoItemView)
        stackView.addArrangedSubview(infoItemView)
        stackView.addArrangedSubview(priceItemView)
        stackView.addArrangedSubview(warehouseItemView)
        stackView.addArrangedSubview(detailItemView)
        stackView.addArrangedSubview(remarkItemView)

        customLayoutScrollView()
        
        detailItemView.attachDictList = CommonDataManager.shared.getDictList(type: .bus_attachment)
    }
    
    func setupBind() {
        infoItemView.selectCategoryBlock = {[weak self] category in
            self?.detailItemView.currentSelectedCategory = category
        }
    }

}
