//
//  StaffEditContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffEditContentView: AutoLayoutScrollView {
    
    var postList: [UserPostModel] = []
    var roleList: [UserRoleModel] = []
    var deptTree: [DeptTreeModel] = []
    var originInfo: UserInfoModel?
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var userInfoVIew: StaffEditUserInfoView = {
        let view = StaffEditUserInfoView()
        return view
    }()
    
    private lazy var jobItemView: StaffFlowSelectView = {
        let view = StaffFlowSelectView()
        view.titleLabel.text = "身份"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var roleItemView: StaffFlowSelectView = {
        let view = StaffFlowSelectView()
        view.titleLabel.text = "角色"
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var spaceItemView: UIView = {
        let view = UIView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 16))
        return view
    }()
    
    private lazy var departmentItemView: StaffTreeSelectView = {
        let view = StaffTreeSelectView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    func setupData(postList: [UserPostModel], roleList: [UserRoleModel], deptTree: [DeptTreeModel], originInfo: UserInfoModel?) {
        self.postList = postList
        self.roleList = roleList
        self.deptTree = deptTree
        self.originInfo = originInfo
        
        userInfoVIew.originInfo = originInfo
        jobItemView.originInfo = originInfo
        roleItemView.originInfo = originInfo
        departmentItemView.originInfo = originInfo
        
        jobItemView.postList = postList
        roleItemView.roleList = roleList
        departmentItemView.deptTree = deptTree
        

    }

    
    func getStaffBody() -> StaffBody? {
        var body = StaffBody()
        guard let url = userInfoVIew.avatarUrl, !url.isEmpty else {
            ToastManager.showText("请设置头像")
            return nil
        }
        body.avatar = url
        
        guard let nickName = userInfoVIew.nickName, !nickName.isEmpty else {
            ToastManager.showText("请填写员工姓名")
            return nil
        }
        body.nickName = nickName
        
        guard let phone = userInfoVIew.phone, !phone.isEmpty else {
            ToastManager.showText("请填写手机号")
            return nil
        }
        body.phonenumber = phone
        
        guard let userName = userInfoVIew.userName, !userName.isEmpty else {
            ToastManager.showText("请填写用户名")
            return nil
        }
        body.userName = userName
        
        let postList = jobItemView.selectedPostList
        guard postList.count > 0 else {
            ToastManager.showText("请至少选择一个身份")
            return nil
        }
        body.postIds = postList.map({ $0.postId })
        
        let roleList = roleItemView.selectedRoleList
        guard roleList.count > 0 else {
            ToastManager.showText("请至少选择一个角色")
            return nil
        }
        body.roleIds = roleList.map({ $0.roleId })
        
        guard let dept = departmentItemView.selectedDept else {
            ToastManager.showText("请选择一个部门")
            return nil
        }
        body.deptId = dept.id
        body.userId = originInfo?.userId
        
        return body
    }
}

private extension StaffEditContentView {
    func setupUI() {
        alwaysBounceVertical = true
        backgroundColor = .mainBackground
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 0, bottom: 12, right: 0))
        }
        
        stackView.addArrangedSubview(userInfoVIew)
        stackView.addArrangedSubview(jobItemView)
        stackView.addArrangedSubview(roleItemView)
        stackView.addArrangedSubview(spaceItemView)
        stackView.addArrangedSubview(departmentItemView)

        customLayoutScrollView()
    }
}
