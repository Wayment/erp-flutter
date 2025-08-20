//
//  StaffFlowSelectView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffFlowSelectView: UIView {
    
    var updateHeightBlock: (() -> ())?
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11)
        return label
    }()
    
    var postList: [UserPostModel] = [] {
        didSet {
            if let postIds = originInfo?.postIds, postIds.count > 0 {
                var indexSet: Set<Int> = []
                let hadPostSet = Set(postIds)
                for (index, item) in postList.enumerated() {
                    if hadPostSet.contains(item.postId) {
                        indexSet.insert(index)
                    }
                }
                tagsView.selectedIndexSet = indexSet
            }
            tagsView.dataSource = postList.map({ $0.postName })
            tagsView.reloadData()
        }
    }
    
    var selectedPostList: [UserPostModel] {
        var list: [UserPostModel] = []
        for index in tagsView.selectedIndexSet {
            list.append(postList[index])
        }
        return list
    }
    
    var roleList: [UserRoleModel] = [] {
        didSet {
            if let roleIds = originInfo?.roleIds, roleIds.count > 0 {
                var indexSet: Set<Int> = []
                let hadRoleSet = Set(roleIds)
                for (index, item) in roleList.enumerated() {
                    if hadRoleSet.contains(item.roleId) {
                        indexSet.insert(index)
                    }
                }
                tagsView.selectedIndexSet = indexSet
            }
            tagsView.dataSource = roleList.map({ $0.roleName })
            tagsView.reloadData()
        }
    }
    
    var selectedRoleList: [UserRoleModel] {
        var list: [UserRoleModel] = []
        for index in tagsView.selectedIndexSet {
            list.append(roleList[index])
        }
        return list
    }
    
    var originInfo: UserInfoModel? {
        didSet {
        }
    }
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
        view.minimumLineSpacing = 10;
        view.minimumInteritemSpacing = 10;
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StaffFlowSelectView {
    func setupUI() {
        backgroundColor = .white
        snp.makeConstraints { make in
            make.width.equalTo(ScreenHelper.minLength)
        }
        addSubview(titleLabel)
        addSubview(tagsView)
        mk.setBottomLine(color: .lineae)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
        }
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-16)
            make.height.equalTo(116)
        }

    }
}


extension StaffFlowSelectView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.imageAlignmentMode = .left
        item.contentView.backgroundColor = UIColor.clear
        item.contentInset = UIEdgeInsets(top: 6, left: 8, bottom: 6, right: 8)
        item.normalImage = UIImage(named: "square_select_normal")
        item.selectIedImage = UIImage(named: "square_select_selected")
        item.titleLabel.textColor = .t44
        item.titleLabel.font = .regular(14)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
    }
    
    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        tagsView.snp.updateConstraints { make in
            make.height.equalTo(sumHeight)
        }
        updateHeightBlock?()
    }
    
}
