//
//  GoodsImportWarehouseView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportWarehouseView: GoodsImportBasePartView {
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    lazy var saveItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "存放仓库"
        view.isRequired = true
        view.selectBlock = {[weak self] in
            self?.selectWarehourse()
        }
        view.invalidTipText = "请选择存放仓库"
        view.selectedWarehouse = WarehouseModel(erpWarehouseId: 2, warehouseName: "总仓库")
        return view
    }()
    
    lazy var arriveItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "到货时间"
        view.selectBlock = {[weak self] in
            self?.showArriveDatePicker()
        }
        view.textField.text = Date().customDateFormat("yyyy-MM-dd")
        return view
    }()
    lazy var putTimeItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "入库时间"
        view.selectBlock = {[weak self] in
            self?.showImportDatePicker()
        }
        view.textField.text = Date().customDateFormat("yyyy-MM-dd")
        return view
    }()
    lazy var putNametemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "入库员"
        view.selectedStaff = UserManager.shared.userInfo?.user
        return view
    }()
    lazy var recyclerItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "回收员"
        view.isRequired = true
        view.invalidTipText = "请选择回收员"
        view.selectBlock = {[weak self] in
            self?.selectRecycler()
        }
        return view
    }()
    lazy var promoterItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "推广员"
        view.selectBlock = {[weak self] in
            self?.selectPromoter()
        }
        return view
    }()
    lazy var customerItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "客服"
        view.selectBlock = {[weak self] in
            self?.selectCustomer()
        }
        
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

private extension GoodsImportWarehouseView {
    func setupUI() {
        titleLabel.text = "仓库信息"
        tipTitle = "为必填"
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44+52*7))
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.bottom.right.equalToSuperview()
        }
        
        stackView.addArrangedSubview(saveItemView)
        stackView.addArrangedSubview(arriveItemView)
        stackView.addArrangedSubview(putTimeItemView)
        stackView.addArrangedSubview(putNametemView)
        stackView.addArrangedSubview(recyclerItemView)
        stackView.addArrangedSubview(promoterItemView)
        stackView.addArrangedSubview(customerItemView)
    }
    
    func selectWarehourse() {
        SceneManager.singleChoiceWarehouse {[weak self] model in
            self?.saveItemView.selectedWarehouse = model
        }
    }
    
    func selectImporter() {
        SceneManager.singleChoiceStaff(.importer, defaultUser: putNametemView.selectedStaff) {[weak self] staff in
            self?.putNametemView.selectedStaff = staff
        }
    }
    
    func selectRecycler() {
        let users = recyclerItemView.selectedStaffList
        SceneManager.multiChoiceStaff(.recycler, defaultUsers: users) {[weak self] staffs in
            self?.recyclerItemView.selectedStaffList = staffs
        }
    }
    
    func selectCustomer() {
        let users = customerItemView.selectedStaffList
        SceneManager.multiChoiceStaff(.customer, defaultUsers: users) {[weak self] staffs in
            self?.customerItemView.selectedStaffList = staffs
        }
    }
    
    func selectPromoter() {
        let users = promoterItemView.selectedStaffList
        SceneManager.multiChoiceStaff(.promoter, defaultUsers: users) {[weak self] staffs in
            self?.promoterItemView.selectedStaffList = staffs
        }
    }
    
    func showArriveDatePicker() {
        let datePickView = DatePickerView()
        datePickView.resultBlock = {[weak self] (date)  in
            self?.arriveItemView.textField.text = date.customDateFormat("yyyy-MM-dd")
        }
        datePickView.show()
    }
    
    func showImportDatePicker() {
        let datePickView = DatePickerView()
        datePickView.resultBlock = {[weak self] (date)  in
            self?.putTimeItemView.textField.text = date.customDateFormat("yyyy-MM-dd")
        }
        datePickView.show()
    }
    
}
