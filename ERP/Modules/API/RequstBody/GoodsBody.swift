//
//  GoodsBody.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable
import SwiftyUserDefaults

struct GoodsDraftModel: SmartCodable {
    
    var goodsBody: GoodsBody = GoodsBody()
    
    var selectedCategory: GoodsCategoryModel?
    var selectedProductSource: CommonDictModel?
    
    var recyclerStaffList: [UserInfoModel] = []
    var promoterStaffList: [UserInfoModel] = []
    var customerStaffList: [UserInfoModel] = []
    
    var selectedType: CommonDictModel?
    var selectedFineness: CommonDictModel?

    var isToastSave: Bool {
        if (goodsBody.erpProductImageList?.count ?? 0) > 0 {
            return true
        }
        if (goodsBody.productName?.count ?? 0) > 0 {
            return true
        }
        return false
    }
    
    static func saveDraft(_ info: GoodsDraftModel?) {
        Defaults[\.importDraftJson] = info?.toJSONString()
    }
    static func getDraft() -> GoodsDraftModel? {
        guard let cacheJson = Defaults[\.importDraftJson] else {
            return nil
        }
        let model = GoodsDraftModel.deserialize(from: cacheJson)
        return model
    }
}


/// 创建商品
struct GoodsBody: SmartCodable {
    
    /// 商品ID
    var erpProductId: Int?

    /// 文件列表
    var erpProductImageList: [GoodsImageBody]?
    
    /// 商品名称
    var productName: String?
    /// 品牌id
    var erpBrandId: Int?
    /// 品类id
    var erpCategoryId: Int?
    /// 商品来源。字典为business_product_source
    var productSource: String?
    /// 来源客户名称
    var customerName: String?
    /// 来源客户手机号
    var customerMobile: String?
    
    /// 成本价
    var costPrice: String?
    /// 专柜价
    var counterPrice: String?
    /// 销售价
    var salesPrice: String?
    /// 同行价
    var tradePrice: String?
    
    
    /// 仓库id
    var erpWarehouseId: Int?
    /// 到货时间 格式yyyy-MM-dd
    var arrivalTime: String?
    /// 入库时间 格式yyyy-MM-dd
    var storageTime: String?
    /// 入库员ID
    var userId: Int?
    /// 回收员
    var recyclerIds: String?
    /// 推广员
    var promoterIds: String?
    /// 客服
    var customerServiceIds: String?
    
    
    /// 商品类型。字典为business_product_type
    var productType: String?
    /// 成色。字典为business_product_fineness
    var fineness: String?
    /// 店铺货编
    var storeProductCode: String?
    /// 货品编号
    var itemCode: String?
    /// 库存数量
    var stock: Int?
    /// 规格型号
    var itemModel: String?
    /// 商品颜色
    var itemColor: String?
    /// 材料说明
    var material: String?
    
    /// 表盘颜色
    var surfaceColor: String?
    /// 表径
    var surfaceDiameter: String?
    /// 表盘形状，字典surface_shape
    var surfaceShape: String?
    /// 表扣类型
    var surfaceType: String?
    
    /// 附件情况
    var erpProductAttachmentCode: String?

    var remark: String?

    
    
    
    
    /// 冻结库存
    var blockedStock: Int?
    /// 仓库状态
    var businessStatus: String?

    var delFlag: String?
    /// 部门ID
    var deptId: Int?

    /// 品牌名称
    var erpBrandName: String?
    /// 品类名称
    var erpCategoryName: String?
    /// 仓库名称
    var erpWarehouseName: String?
    
    /// 最后一次移库记录ID
    var lastMovingId: Int?
    /// 商品主图
    var productImage: String?
    var productNameSpec: String?

    /// 上架时间 格式yyyy-MM-dd
    var putOnTime: Date?

    /// 退还数据;其它出库为退还
    var returnNum: Int?
    /// 已售数量
    var salesNum: Int?
    /// 可售库存
    var sellableStock: Int?
    /// 状态。字典为business_product_status
    var status: String?
    var statuss: String?

    var updateBy: String?
    var updateTime: String?

    /// 入库员名称
    var userName: String?
}


enum GoodsImageType: String, SmartCaseDefaultable {
    case image = "1"
    case video = "2"
}

/// 商品图片实体
// MARK: - 商品图片实体
struct GoodsImageBody: SmartCodable {
    /// 图片/视频域名
    var imageUrl: String?
    var videoUrl: String?
    /// 是否主图;Y:是，N：否
    var main: String?
    /// 类型;1：图片，2：视频
    var type: GoodsImageType?
    
    static func mainImage(_ url: String) -> GoodsImageBody {
        var body = GoodsImageBody()
        body.imageUrl = url
        body.main = "Y"
        body.type = .image
        return body
    }
    
    static func normalImage(_ url: String) -> GoodsImageBody {
        var body = GoodsImageBody()
        body.imageUrl = url
        body.main = "N"
        body.type = .image
        return body
    }
    
    static func video(coverUrl: String, videoUrl: String) -> GoodsImageBody {
        var body = GoodsImageBody()
        body.imageUrl = coverUrl
        body.main = "N"
        body.type = .video
        body.videoUrl = videoUrl
        return body
    }
    
}
