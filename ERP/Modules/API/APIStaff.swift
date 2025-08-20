//
//  APIStaff.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import Foundation
import MarkhorKit
import RxSwift
import SwiftyJSON

/// 员工管理
class APIStaff {
    
    /// 获取不同类型员工列表
    static func list(name: String?) -> Single<[DepartmentUserModel]> {
        var params = [String: Any]()
        if let name, !name.isEmpty {
            params["nickName"] = name
        }
        let path = "/api/user/list"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectListRequest(request, listParam: "rows")
    }
    
    /// 详情
    static func detail(userId: Int) -> Single<UserInfoModel> {
        let params = [String: Any]()
        let path = "/api/user/\(userId)"
        let request = MKRequest(method: .get, path: path, parameters: params)
        return MKCloud.objectRequest(request)
    }
    
    /// 新增员工
    static func createStaff(body: StaffBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/user"
        let request = MKRequest(method: .post, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 修改员工
    static func modify(body: StaffBody) -> Single<Any> {
        let params = body.toDictionary()
        let path = "/api/user"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 冻结用户
    static func blockUser(_ userId: Int, isBlock: Bool) -> Single<Any> {
        var params = [String: Any]()
        params["userId"] = userId
        params["status"] = isBlock ? "1" : "0"
        let path = "/api/user/changeStatus"
        let request = MKRequest(method: .put, path: path, parameters: params)
        return MKCloud.dataRequest(request)
    }
    
    /// 身份，角色，部门数据
    static func postRoleDeptData() -> Single<([UserPostModel], [UserRoleModel], [DeptTreeModel])> {
        let sing1 = APICommonData.postList()
        let sing2 = APICommonData.roleList()
        let sing3 = APICommonData.deptTree()
        return Single.zip(sing1, sing2, sing3)
    }
    
}
