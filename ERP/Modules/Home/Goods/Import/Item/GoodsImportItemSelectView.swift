//
//  GoodsImportItemSelectView.swift
//  ERP
//
//  Created by wyman on 2025/1/20.
//

import UIKit
import MarkhorKit
import IQKeyboardManager

class GoodsImportItemSelectView: GoodsImportItemBaseView {
    
    var selectBlock: (() -> ())?
    
    var selectedStaff: UserInfoModel? {
        didSet {
            textField.text = selectedStaff?.nickName
        }
    }
    
    var selectedStaffListIds: String? {
        guard selectedStaffList.count > 0 else { return nil }
        return selectedStaffList.map({ "\($0.userId)" }).joined(separator: ",")
    }
    var selectedStaffList: [UserInfoModel] = [] {
        didSet {
            textField.text = selectedStaffList.map({ $0.nickName }).joined(separator: ",")
        }
    }
    
    var selectedBrand: GoodsBrandModel? {
        didSet {
            textField.text = selectedBrand?.brandName
        }
    }
    
    var selectedCategory: GoodsCategoryModel? {
        didSet {
            textField.text = selectedCategory?.categoryName
        }
    }
    
    var selectedWarehouse: WarehouseModel? {
        didSet {
            textField.text = selectedWarehouse?.warehouseName
        }
    }
    
    var selectedDictModel: CommonDictModel? {
        didSet {
            textField.text = selectedDictModel?.dictLabel
        }
    }
    
    private lazy var arrowView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "filter_more_arrow"))
        return view
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t18
        view.textAlignment = .right
        view.isUserInteractionEnabled = false
        view.placeholder = "请选择"
        return view
    }()
    
    private lazy var clickButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            UIViewController.mk.current()?.view.endEditing(true)
            self?.selectBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsImportItemSelectView {
    func setupUI() {
        addSubview(clickButton)
        addSubview(arrowView)
        addSubview(textField)
        clickButton.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(120)
        }
        arrowView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
        textField.snp.makeConstraints { make in
            make.right.equalTo(-26)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength*0.6)
        }
    }
}
