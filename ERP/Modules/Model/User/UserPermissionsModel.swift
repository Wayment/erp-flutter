//
//  UserPermissionsModel.swift
//  ERP
//
//  Created by wyman on 2025/4/28.
//

import UIKit
import MarkhorKit

class UserBasePermissionsModel: NSObject {
    let permissionSet: Set<String>
    init(permissionSet: Set<String>) {
        self.permissionSet = permissionSet
    }
}

class UserPermissionsModel: UserBasePermissionsModel {
    
    var home: HomePermissionsModel
    var mine: MinePermissionsModel
    
    var staff: StaffPermissionsModel
    var role: RolePermissionsModel

    var warehouse: WarehousePermissionsModel
    var product: ProductPermissionsModel
    var reservation: ReservationPermissionsModel
    var move: MovePermissionsModel
    var print: PrintPermissionsModel
    var order: OrderPermissionsModel
    var log: LogPermissionsModel
    var stocktaking: StocktakingPermissionsModel

    override init(permissionSet: Set<String>) {
        mine = MinePermissionsModel(permissionSet: permissionSet)
        home = HomePermissionsModel(permissionSet: permissionSet)
        
        staff = StaffPermissionsModel(permissionSet: permissionSet.filter({ $0.hasPrefix("api:user") }))
        role = RolePermissionsModel(permissionSet: permissionSet.filter({ $0.hasPrefix("api:role") }))
        
        warehouse = WarehousePermissionsModel(permissionSet: permissionSet)
        product = ProductPermissionsModel(permissionSet: permissionSet)
        reservation = ReservationPermissionsModel(permissionSet: permissionSet)
        move = MovePermissionsModel(permissionSet: permissionSet)
        print = PrintPermissionsModel(permissionSet: permissionSet)
        order = OrderPermissionsModel(permissionSet: permissionSet)
        log = LogPermissionsModel(permissionSet: permissionSet)
        stocktaking = StocktakingPermissionsModel(permissionSet: permissionSet)

        super.init(permissionSet: permissionSet)
    }

}

/// 我的页面权限
class MinePermissionsModel: UserBasePermissionsModel {
    lazy var role: Bool = { return UserManager.shared.permission.role.list }()
    lazy var staff: Bool = { return UserManager.shared.permission.staff.list }()
}


/// 首页权限
class HomePermissionsModel: UserBasePermissionsModel {
    /// 商品管理
    lazy var prodcutList: Bool = { return UserManager.shared.permission.product.list }()
    /// 商品入库
    lazy var prodcutAdd: Bool = { return UserManager.shared.permission.product.add }()
    /// 商品出库
    lazy var orderAdd: Bool = { return UserManager.shared.permission.order.add }()
    /// 商品移库
    lazy var productMove: Bool = { return UserManager.shared.permission.move.list }()
    /// 修改记录
    lazy var log: Bool = { return true }()
    /// 库存盘点
    lazy var stocktaking: Bool = { return UserManager.shared.permission.stocktaking.list }()
    /// 仓库管理
    lazy var warehouseList: Bool = { return UserManager.shared.permission.warehouse.list }()
    /// 打印设置
    lazy var print: Bool = { return UserManager.shared.permission.print.tagList }()
    /// 商品预定
    lazy var reservation: Bool = { return UserManager.shared.permission.reservation.list }()
    /// 出库记录
    lazy var order: Bool = { return UserManager.shared.permission.order.list }()
}


/// 员工管理
class StaffPermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:user:list") }()
    lazy var add: Bool = { return permissionSet.contains("api:user:add") }()
    lazy var edit: Bool = { return permissionSet.contains("api:user:edit") }()
}

/// 角色管理
class RolePermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:role:list") }()
    lazy var add: Bool = { return permissionSet.contains("api:role:add") }()
    lazy var edit: Bool = { return permissionSet.contains("api:role:edit") }()
}


/// 仓库权限
class WarehousePermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:warehouse:list") }()
    lazy var add: Bool = { return permissionSet.contains("api:warehouse:add") }()
    lazy var edit: Bool = { return permissionSet.contains("api:warehouse:edit") }()
    lazy var remove: Bool = { return permissionSet.contains("api:warehouse:remove") }()
}

/// 商品权限
class ProductPermissionsModel: UserBasePermissionsModel {
    /// 商品查询
    lazy var list: Bool = { return permissionSet.contains("api:product:list")}()
    /// 商品入库
    lazy var add: Bool = { return permissionSet.contains("api:product:add") }()
    /// 商品统计
    lazy var statistics: Bool = { return permissionSet.contains("api:product:statistics") }()
    /// 商品修改
    lazy var edit: Bool = { return permissionSet.contains("api:product:edit") }()
    /// 商品上架
    lazy var puton: Bool = { return permissionSet.contains("api:product:puton") }()
    /// 取消上架
    lazy var putoff: Bool = { return permissionSet.contains("api:product:putoff") }()
    /// 库存锁定
    lazy var lock: Bool = { return permissionSet.contains("api:product:lock")}()
    /// 库存解锁
    lazy var unlock: Bool = { return permissionSet.contains("api:product:unlock")}()
    /// 批量改价
    lazy var priceEdit: Bool = { return permissionSet.contains("api:product:price:edit") }()
    /// 打印商品
    lazy var print: Bool = { return permissionSet.contains("api:product:print") }()
}

/// 商品预定
class ReservationPermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:reservation:list") }()
    lazy var add: Bool = { return permissionSet.contains("api:reservation:add") }()
    lazy var edit: Bool = { return permissionSet.contains("api:reservation:edit") }()
    lazy var remove: Bool = { return permissionSet.contains("api:reservation:remove") }()
}

/// 商品移库
class MovePermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:move:list") }()
    lazy var query: Bool = { return permissionSet.contains("api:move:query") }()
    lazy var add: Bool = { return permissionSet.contains("api:move:add") }()
    lazy var edit: Bool = { return permissionSet.contains("api:move:edit") }()
}

/// 打印设置
class PrintPermissionsModel: UserBasePermissionsModel {
    lazy var tagList: Bool = { return permissionSet.contains("api:pringTag:list") }()
    lazy var tagAdd: Bool = { return permissionSet.contains("api:pringTag:add") }()
    lazy var tagEdit: Bool = { return permissionSet.contains("api:pringTag:edit") }()
    lazy var tagRemove: Bool = { return permissionSet.contains("api:pringTag:remove") }()
}

/// 出库
class OrderPermissionsModel: UserBasePermissionsModel {
    /// 查询
    lazy var list: Bool = { return permissionSet.contains("api:order:list") }()
    /// 统计
    lazy var statistics: Bool = { return permissionSet.contains("api:order:statistics") }()
    /// 商品出库
    lazy var add: Bool = { return permissionSet.contains("api:order:add") }()
    /// 其他出库
    lazy var refund: Bool = { return permissionSet.contains("api:order:return") }()
    /// 修改出库单
    lazy var edit: Bool = { return permissionSet.contains("api:order:edit") }()
    /// 取消出库单
    lazy var cancel: Bool = { return permissionSet.contains("api:order:cancel") }()
    /// 打印出库单
    lazy var print: Bool = { return permissionSet.contains("api:order:print") }()
}

/// 修改记录
class LogPermissionsModel: UserBasePermissionsModel {
    lazy var orderList: Bool = { return permissionSet.contains("api:order:log:list") }()
}

/// 库存盘点
class StocktakingPermissionsModel: UserBasePermissionsModel {
    lazy var list: Bool = { return permissionSet.contains("api:stocktaking:list") }()
    lazy var add: Bool = { return permissionSet.contains("api:stocktaking:add") }()
    lazy var pd: Bool = { return permissionSet.contains("api:stocktaking:pd") }()
    lazy var edit: Bool = { return permissionSet.contains("api:stocktaking:edit") }()
}
