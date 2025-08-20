//
//  WarehouseEditContentView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditContentView: AutoLayoutScrollView {

    var deptList: [DeptTreeModel] = [] {
        didSet {
            departListItemView.dataList = deptList
            typeItemView.dictList = CommonDataManager.shared.getDictList(type: .bus_warehouse_type)
            deptItemView.dictList = CommonDataManager.shared.getDictList(type: .bus_warehouse_dept)
        }
    }
    
    var editDetail: WarehouseModel? {
        didSet {
            guard let editDetail else { return }
            
            departListItemView.selectedIdSet = Set(editDetail.erpWarehouseDeptList.map({ $0.deptId }))
            
            nameItemView.textField.text = editDetail.warehouseName
            remarkItemView.textView.text = editDetail.remark
            
            typeItemView.defalutDictValue = editDetail.type
            deptItemView.defalutDictValue = editDetail.warehousePermission
            if editDetail.warehousePermission == CommonDictValue.WarehousePermissionPart {
                departListItemView.isHidden = false
                customLayoutScrollView()
            }
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFreeFillStack()
        return view
    }()
    
    private lazy var nameItemView: WarehouseEditRowInputView = {
        let view = WarehouseEditRowInputView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        return view
    }()
    
    private lazy var typeItemView: WarehouseEditRowSelectView = {
        let view = WarehouseEditRowSelectView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        view.titleLabel.text = "仓库类型"
        return view
    }()
    
    private lazy var deptItemView: WarehouseEditRowSelectView = {
        let view = WarehouseEditRowSelectView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 52))
        view.titleLabel.text = "关联部门"
        view.selectedDictBlock = {[weak self] dict in
            self?.handleSelectedDeptItem(dict)
        }
        return view
    }()
    
    private lazy var departListItemView: WarehouseEditDepartmentView = {
        let view = WarehouseEditDepartmentView()
        view.isHidden = true
        view.updateHeightBlock = {[weak self] in
            self?.customLayoutScrollView()
        }
        return view
    }()
    
    private lazy var remarkItemView: WarehouseEditRemarkView = {
        let view = WarehouseEditRemarkView()
        view.mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 200))
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    
    func getAskBody() -> WarehouseBody? {
        var body = WarehouseBody()
        
        guard let name = nameItemView.textField.text, !name.isEmpty else {
            ToastManager.showText(nameItemView.textField.placeholder ?? "")
            return nil
        }
        
        body.warehouseName = name
        body.type = typeItemView.selectedDictModel?.dictValue
        body.warehousePermission = deptItemView.selectedDictModel?.dictValue
        if body.warehousePermission == CommonDictValue.WarehousePermissionPart {
            body.erpWarehouseDeptList = departListItemView.selectedList.map({ WarehouseDeptBody(deptId: $0.id) })
        }
        body.remark = remarkItemView.textView.text

        return body
    }

}

private extension WarehouseEditContentView {
    func setupUI() {
        alwaysBounceVertical = true
        contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)
        containView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        stackView.addArrangedSubview(nameItemView)
        stackView.addArrangedSubview(typeItemView)
        stackView.addArrangedSubview(deptItemView)
        stackView.addArrangedSubview(departListItemView)
        stackView.addArrangedSubview(remarkItemView)

        customLayoutScrollView()
    }
    
    func handleSelectedDeptItem(_ dict: CommonDictModel) {
        if dict.dictValue == CommonDictValue.WarehousePermissionPart {
            departListItemView.isHidden = false
        } else {
            departListItemView.isHidden = true
        }
        customLayoutScrollView()
    }
}
