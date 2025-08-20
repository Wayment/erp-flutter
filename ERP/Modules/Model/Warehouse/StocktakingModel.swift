//
//  StocktakingModel.swift
//  ERP
//
//  Created by wyman on 2025/3/21.
//

import Foundation
import SmartCodable

enum StocktakingStatus: String, SmartCaseDefaultable {
    case begin = "0" // 正在盘点
    case end   = "1" // 盘点结束
}

/// 状态1、待盘。2、已盘
enum StocktakingItemStatus: String, SmartCaseDefaultable {
    case wait = "1" // 待盘
    case done = "2" // 已盘
}

/// 盘点状态。1：应盘。2：已盘。3：未盘。4：盈，5：亏
enum StocktakingTaskStatus: Int, SmartCaseDefaultable {
    case should = 1
    case actual = 2
    case wait   = 3
    case profit = 4
    case lose   = 5
}


/// 盘点管理实体
// MARK: - 盘点管理实体
struct StocktakingRecordModel: SmartCodable {

    var createById: Int = 0
    var createBy: String = ""
    var createTime: String = ""
    /// 当前盘点任务明细列表
    var detailList: StocktakingTableDataInfo = StocktakingTableDataInfo()
    /// 盘点id
    var erpStocktakingId: Int = 0
    /// 是否锁定仓库，1：锁定
    var isLock: Int = 0

    var remark: String?
    /// 应盘
    var shouldNum: Int = 0
    /// 实盘
    var actualNum: Int = 0
    /// 未盘
    var waitNum: Int = 0
    /// 亏
    var loseNum: Int = 0
    /// 盈
    var profitNum: Int = 0
    
    /// 状态。字典为bus_stocktaking_status
    var status: StocktakingStatus = .begin
    /// 盘点仓库的ID
    var stocktakingWarehouseIds: String = ""
    /// 盘点的仓库名称
    var stocktakingWarehouseNames: String = ""
    /// 是否弹出二次确认提示，1：未。2：已弹。不传默认为1
    var type: Int = 1
    var updateTime: String?
}

/// 当前盘点任务明细列表
///
/// TableDataInfo
// MARK: - TableDataInfo
struct StocktakingTableDataInfo: SmartCodable {
    var rows: [StocktakingItemModel] = []
    var total: Int = 0
}

/// 统计对象
// MARK: - 统计对象
struct StocktakingStaticModel: SmartCodable {
    /// 库存成本明细
    var costList: [StocktakingStaticValueModel] = []
    /// 库存成本/定金金额
    var costTotal: Double = 0
    /// 历史库存件数
    var hisStoreNum: Int = 0
    /// 在库锁定件数
    var lockStoreNum: Int = 0
    /// 退货件数
    var returnStoreNum: Int = 0
    /// 销售件数/定货件数
    var salesStoreNum: Int = 0
    /// 库存明细
    var storeList: [StocktakingStaticValueModel] = []
    /// 库存件数
    var storeNum: Int = 0
}

/// 统计明细对象
// MARK: - 统计明细对象
struct StocktakingStaticValueModel: SmartCodable {
    /// 显示内容
    var label: String = ""
    /// 值
    var value: String = ""
}



struct StocktakingWarehouseListModel: SmartCodable {
    /// 不可选择的仓库
    var cannotSelectList: [StocktakingWarehouseModel] = []
    /// 可选择的仓库
    var canSelectList: [StocktakingWarehouseModel] = []
}


struct StocktakingWarehouseModel: SmartCodable {
    /// 仓库id
    var erpWarehouseId: Int = 0
    /// 库存数
    var stockNum: Int = 0
    /// 仓库名称
    var warehouseName: String = ""
}



/// 盘点明细实体
// MARK: - 盘点明细实体
struct StocktakingItemModel: SmartCodable {
    /// 实盘
    var actualNum: Int = 0
    /// 来源客户名称
    var customerName: String?
    /// 品牌名称
    var erpBrandName: String?
    /// 品类名称
    var erpCategoryName: String?
    /// 商品id
    var erpProductId: Int = 0
    /// id
    var erpStocktakingDetailId: Int = 0
    /// 盘点任务id
    var erpStocktakingId: Int = 0
    /// 仓库名称
    var erpWarehouseName: String = ""
    /// 亏
    var loseNum: Int = 0
    /// 商品主图
    var productImage: String = ""
    /// 商品名称
    var productName: String = ""
    /// 商品来源。字典为business_product_source
    var productSource: String = ""
    /// 盈
    var profitNum: Int = 0
    /// 备注
    var remark: String?
    /// 应盘
    var shouldNum: Int = 0
    /// 状态1、待盘。2、已盘
    var status: StocktakingItemStatus = .wait
    /// 店铺货编
    var storeProductCode: String = ""
    /// 类型;2：盘点范围外
    var type: String?
    /// 盘点人
    var updateBy: String?
    /// 盘点时间
    var updateTime: Date?
}


/// 盘点管理实体
// MARK: - 盘点管理实体
struct StocktakingTestTestModel: SmartCodable {
    /// 实盘
    var actualNum: Int = 0
    /// 创建者
    var createBy: String = ""
    /// 创建时间
    var createTime: String = ""
    /// 盘点id
    var erpStocktakingId: Int = 0
    /// 是否锁定仓库，1：锁定
    var isLock: Int = 1
    /// 亏
    var loseNum: Int = 0
    /// 盈
    var profitNum: Int = 0
    var remark: String?
    /// 应盘
    var shouldNum: Int = 0
    /// 状态。字典为bus_stocktaking_status
    var status: StocktakingStatus = .begin
    /// 盘点仓库的ID
    var stocktakingWarehouseIds: String = ""
    /// 盘点的仓库名称
    var stocktakingWarehouseNames: String = ""
    /// 是否弹出二次确认提示，1：未。2：已弹。不传默认为1
    var type: Int = 1
    var updateTime: String?
    /// 未盘
    var waitNum: Int = 0
}

