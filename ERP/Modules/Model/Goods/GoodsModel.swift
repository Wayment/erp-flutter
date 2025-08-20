//
//  GoodsModel.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

enum GoodsModelStatus: String, SmartCaseDefaultable {
    case putoff = "0" //已下架
    case wait   = "1" //待上架
    case puton  = "2" //已上架
}

/// 商品实体
// MARK: - ERPProduct
struct GoodsModel: SmartCodable {
    /// 到货时间 格式yyyy-MM-dd
    var arrivalTime: String?
    /// 冻结库存
    var blockedStock: Int = 0
    /// 仓库状态
    var businessStatus: String = ""
    /// 成本价
    var costPrice: String = ""
    /// 专柜价
    var counterPrice: String = ""
    /// 来源客户手机号
    var customerMobile: String = ""
    /// 来源客户名称
    var customerName: String = ""
    /// 客服
    var customerService: String = ""
    /// 客服ID列表
    var customerServiceIds: String = ""
    var delFlag: String = ""
    /// 部门ID
    var deptId: Int = 0
    var deptName: String = ""
    /// 品牌id
    var erpBrandId: Int = 0
    /// 品牌名称
    var erpBrandName: String = ""
    /// 品类id
    var erpCategoryId: Int = 0
    /// 品类名称
    var erpCategoryName: String = ""
    /// 附件情况
    var erpProductAttachmentCode: String = ""
    var erpProductAttachmentCodeStr: String = ""
    /// 商品ID
    var erpProductId: Int = 0
    /// 文件列表
    var erpProductImageList: [GoodsImageModel] = []
    /// 仓库id
    var erpWarehouseId: Int = 0
    /// 仓库名称
    var erpWarehouseName: String = ""
    /// 成色。字典为business_product_fineness
    var fineness: String = ""
    var finenessStr: String = ""
    /// 商品颜色
    var itemColor: String = ""
    /// 规格型号
    var itemModel: String = ""
    /// 全文搜索列;搜索列
    var keyWord: String = ""
    /// 最后一次移库记录ID
    var lastMovingId: Int = 0
    /// 材料说明
    var material: String  = ""
    /// 商品主图
    var productImage: String = ""
    /// 商品名称
    var productName: String = ""
    var productNameSpec: String = ""
    /// 商品来源。字典为business_product_source
    var productSource: String = ""
    /// 商品类型。字典为business_product_type
    var productType: String = ""
    var productTypeName: String = ""
    /// 推广员
    var promoter: String  = ""
    /// 推广员ID列表
    var promoterIds: String = ""
    /// 上架时间 格式yyyy-MM-dd
    var putOnTime: String?
    /// 回收员
    var recycler: String = ""
    /// 回收员ID列表
    var recyclerIds: String  = ""
    var remark: String  = ""
    /// 退还数据;其它出库为退还
    var returnNum: Int = 0
    /// 已售数量
    var salesNum: Int = 0
    /// 销售价
    var salesPrice: String = ""
    /// 可售库存
    var sellableStock: Int = 0
    /// 排序
    var sort: Int = 0
    /// 状态。字典为business_product_status
    var status: GoodsModelStatus = .wait
    /// 库存数量
    var stock: Int = 0
    /// 入库时间 格式yyyy-MM-dd
    var storageTime: String?
    /// 货品编号
    var itemCode: String = ""
    /// 店铺货编
    var storeProductCode: String = ""
    /// 同行价
    var tradePrice: String = ""
    var updateBy: String = ""
    var updateTime: String?
    var createTime: String = ""
    
    /// 是否手表品类;Y:是，N：否
    var surfaceCategory: String = "N"
    /// 表盘颜色
    var surfaceColor: String = ""
    /// 表径
    var surfaceDiameter: String = ""
    /// 表盘形状，字典surface_shape
    var surfaceShape: String = ""
    /// 表扣类型
    var surfaceType: String = ""
    
    /// 入库员ID
    var userId: Int = 0
    /// 入库员名称
    var userName: String = ""
}

extension GoodsModel {

    var attachmentTagList: [String] {
        let attachmentList = erpProductAttachmentCode.components(separatedBy: ",")
        let attachmentDict = CommonDataManager.shared.getDictTypeValue(type: .bus_attachment)
        let textList = attachmentList.compactMap({ attachmentDict[$0]?.dictLabel })
        return textList
    }
    
    var productSourceText: String {
        return productSource.erp.commonDataLabel(.business_product_source) ?? ""
    }
    
    var isSurfaceCategory: Bool {
        return surfaceCategory == "Y"
    }
}

/// 商品图片实体
// MARK: - 商品图片实体
struct GoodsImageModel: SmartCodable {
    var deptId: Int? = 0
    /// 商品ID
    var erpProductId: Int = 0
    /// 图片ID
    var erpProductImageId: Int = 0
    /// 图片/视频域名
    var imageUrl: String = ""
    var videoUrl: String = ""
    /// 是否主图;Y:是，N：否
    var main: String = "N"
    var remark: String = ""
    /// 类型;1：图片，2：视频
    var type: String = "1"
    var updateTime: Date = Date()
    
    var isVideo: Bool {
        return type == "2"
    }
}


/// 商品实体
// MARK: - ERPProduct
struct GoodsListGrandModel: SmartCodable {
    var total: Int = 0
    var rows: [GoodsModel] = []
    var statistics: GoodsListStatisticsModel = GoodsListStatisticsModel()
}


struct GoodsListStatisticsModel: SmartCodable {
    /// 库存件数
    var storeNum: Int = 0
    /// 库存成本/定金金额
    var costTotal: Double = 0
    /// 历史库存件数
    var hisStoreNum: Int = 0
    
    /// 库存明细
    var storeList: [GoodsListStatisticsValueModel] = []
    /// 库存成本明细
    var costList: [GoodsListStatisticsValueModel] = []
    
    /// 在库锁定件数
    var lockStoreNum: Int = 0
    /// 销售件数/定货件数
    var salesStoreNum: Int = 0
    /// 退货件数
    var returnStoreNum: Int = 0
    
}


struct GoodsListStatisticsValueModel: SmartCodable {
    var label: String = ""
    var value: String = ""
    
    /// 是否重点标记
    var isKeyMark: Bool = false
}
