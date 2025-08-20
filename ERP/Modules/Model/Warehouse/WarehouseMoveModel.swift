//
//  WarehouseMoveModel.swift
//  ERP
//
//  Created by wyman on 2025/4/6.
//

import Foundation
import SmartCodable

/// 商品移库实体
// MARK: - 商品移库实体
struct WarehouseMoveRecordModel: SmartCodable {
    var createById: Int = 0
    var createBy: String = ""
    var createTime: String = ""
    var deptId: Int?
    /// 移库ID，移库ID
    var erpWarehouseMoveId: Int = 0
    /// 移动的商品数量，移动的商品数量
    var moveProductNum: Int = 0
    /// 移动的库存总数，移动的库存总数
    var moveProductStore: Int = 0
    /// 移动的商品ID,以逗号分隔，只有新增时有用，查询时返回空值
    var productIds: String = ""
    /// 商品图片，商品图片，逗号分隔
    var productImgs: String = ""
    /// 备注
    var remark: String?
    /// 状态;1：移库完成。2：还原完成。1时才可操作还原
    var status: String?
    /// 目标仓库ID，目标仓库ID
    var targetWarehouseId: Int = 0
    /// 目标仓库名称，目标仓库名称
    var targetWarehouseName: String = ""
    /// 更新时间
    var updateTime: String?
    /// 移库涉及到的仓库
    var warehouseList: [WarehouseMoveItemModel] = []
}

/// 移库涉及到的仓库列表
// MARK: - 移库涉及到的仓库列表
struct WarehouseMoveItemModel: SmartCodable {
    /// 仓库id
    var erpWarehouseId: Int = 0
    /// 具体的移库商品详情
    var itemList: [WarehouseMoveGoodsModel] = []
    /// 移动的商品数量
    var moveProductNum: Int = 0
    /// 移动的库存总数
    var moveProductStore: Int = 0
    /// 仓库名称
    var warehouseName: String = ""
}

/// 商品移库明细实体
// MARK: - 商品移库明细实体
struct WarehouseMoveGoodsModel: SmartCodable {
    /// 成本价
    var costPrice: String = ""
    var createById: Int = 0
    /// 来源客户名称
    var customerName: String = ""
    var deptId: Int?
    /// 品牌名称
    var erpBrandName: String?
    /// 品类名称
    var erpCategoryName: String?
    /// 商品ID
    var erpProductId: Int = 0
    /// 原仓库id
    var erpWarehouseId: Int = 0
    /// 移库ID
    var erpWarehouseMoveId: Int = 0
    /// 明细ID
    var erpWarehouseMoveItemId: Int = 0
    /// 原仓库名称
    var erpWarehouseName: String = ""
    /// 现在仓库名称
    var nowWarehouseName: String = ""
    /// 图片
    var productImage: String = ""
    /// 商品名称
    var productName: String = ""
    /// 商品来源
    var productSource: String = ""
    var remark: String?
    /// 移动状态;字典：erp_move_item_status
    var status: String?
    /// 库存数量
    var stock: Int = 0
    /// 店铺货编
    var storeProductCode: String = ""
    /// 目标仓库ID
    var targetWarehouseId: Int = 0
    /// 目标仓库名称
    var targetWarehouseName: String = ""
    var updateTime: String?
}

extension WarehouseMoveRecordModel {
    var allMoveGoodsList: [WarehouseMoveGoodsModel] {
        var list: [WarehouseMoveGoodsModel] = []
        warehouseList.forEach { itemModel in
            list.append(contentsOf: itemModel.itemList)
        }
        return list
    }
}
