//
//  APICommonData.swift
//  ERP
//
//  Created by wyman on 2025/3/19.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

class APICommonData {
    
    /// 根据字典类型查询字典数据信息 - 会自动更新CommonDataManager的缓存
    static func dictData(_ dictType: CommonDataDictType) -> Single<[CommonDictModel]> {
        let params = [String: Any]()
        let path = "/system/dict/data/type/\(dictType.rawValue)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request).map { list in
            CommonDataManager.shared.setDictList(type: dictType, list: list)
            return list
        }
    }
    
    /// 所有字典列表
    static func allDictData() -> Single<[CommonDicGrandtModel]> {
        let params = [String: Any]()
        let path = "/system/dict/type/allDictType"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 获取角色选择框列表
    static func roleList() -> Single<[UserRoleModel]> {
        let params = [String: Any]()
        let path = "/system/role/optionselect"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 获取身份选择框列表
    static func postList() -> Single<[UserPostModel]> {
        let params = [String: Any]()
        let path = "/system/post/optionselect"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 获取菜单下拉树列表(角色菜单？)
    static func roleMenuTree() -> Single<[RoleMenuModel]> {
        let params = [String: Any]()
        let path = "/system/menu/treeselect"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 获取部门树列表（树状）
    static func deptTree() -> Single<[DeptTreeModel]> {
        let params = [String: Any]()
        let path = "/system/user/deptTree"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 获取部门列表（数组）
    static func deptList() -> Single<[DeptTreeModel]> {
        return deptTree().map { treeList in
            var list: [DeptTreeModel] = []
            for item in treeList {
                list.append(contentsOf: getDeptAllList(item, parent: nil))
            }
            return list
        }
    }
    
    private static func getDeptAllList(_ model: DeptTreeModel, parent: DeptTreeModel?) -> [DeptTreeModel] {
        var setModel = model
        setModel.parentLabel = parent?.label
        var list: [DeptTreeModel] = [setModel]
        if model.children.count > 0 {
            for item in model.children {
                list.append(contentsOf: getDeptAllList(item, parent: model))
            }
            return list
        }
        return list
    }

    /// 品牌下拉框列表
    static func brandList(_ name: String?, isHot: Bool) -> Single<[GoodsBrandModel]> {
        var params = [String: Any]()
        if let name, !name.isEmpty {
            params["brandName"] = name
        }
        /// type。 1 为仅查出常用的。 其它查全部有效的
        params["type"] = isHot ? 1 : 0
        let path = "/erp/brand/listInfo"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 品类下拉框列表
    static func categoryList(isHot: Bool) -> Single<[GoodsCategoryModel]> {
        var params = [String: Any]()
        /// type.type=1时只拿 一级品类不包常用 。type=2时。返回所有品类
        params["type"] = isHot ? 1 : 2
        let path = "/erp/category/listInfo"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
    /// 仓库下拉框列表
    static func warehouseList() -> Single<[WarehouseModel]> {
        let params = [String: Any]()
        let path = "/erp/warehouse/listNormal"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 获取不同类型员工列表
    static func staffList(_ name: String?, listType: PersonSelectType) -> Single<[DepartmentUserModel]> {
        var params = [String: Any]()
        params["postType"] = listType.rawValue
        if let name, !name.isEmpty {
            params["nickName"] = name
        }
        let path = "/system/user/listStaff"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request)
    }
    
}
