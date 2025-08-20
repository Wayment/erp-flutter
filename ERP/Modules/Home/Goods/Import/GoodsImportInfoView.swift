//
//  GoodsImportInfoView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportInfoView: GoodsImportBasePartView {
    
    var selectCategoryBlock: ((_ category: GoodsCategoryModel?) -> ())?
    
    lazy var nameItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "商品名称"
        view.textField.placeholder = "请输入商品名称"
        view.invalidTipText = "请输入商品名称"
        view.isRequired = true
        return view
    }()
    
    lazy var brandItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "商品品牌"
        view.isRequired = true
        view.selectBlock = {[weak self] in
            self?.selectBrand()
        }
        view.invalidTipText = "请选择商品品牌"
        return view
    }()
    lazy var categoryItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "商品品类"
        view.isRequired = true
        view.selectBlock = {[weak self] in
            self?.selectCategory()
        }
        view.invalidTipText = "请选择商品品类"
        return view
    }()
    
    lazy var sourceItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "商品来源"
        view.isRequired = true
        view.selectBlock = {[weak self] in
            self?.handleSelectFrom()
        }
        view.invalidTipText = "请选择商品来源"
        //默认值
        let typeList = CommonDataManager.shared.getDictList(type: .business_product_source)
        view.selectedDictModel = typeList.first(where: { $0.dictLabel == "客户回收" })
        return view
    }()
    
    lazy var clientNameItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "来源客户名称"
        view.textField.placeholder = "请填写客户名称"
        return view
    }()
    
    lazy var clientPhoneItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.textField.maxCount = 11
        view.textField.keyboardType = .numberPad
        view.titleLabel.text = "来源客户手机号"
        view.textField.placeholder = "请填写客户手机号"
        view.invalidTipText = "请输入正确手机号"
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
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

private extension GoodsImportInfoView {
    
    func setupUI() {
        titleLabel.text = "商品信息"
        tipTitle = "为必填"
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 44+52*6))
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.bottom.right.equalToSuperview()
        }
        
        stackView.addArrangedSubview(nameItemView)
        stackView.addArrangedSubview(brandItemView)
        stackView.addArrangedSubview(categoryItemView)
        stackView.addArrangedSubview(sourceItemView)
        stackView.addArrangedSubview(clientNameItemView)
        stackView.addArrangedSubview(clientPhoneItemView)
    }
    
    func selectBrand() {
        SceneManager.singleChoiceBrand(defaultId: brandItemView.selectedBrand?.erpBrandId) {[weak self] brand in
            self?.brandItemView.selectedBrand = brand
        }
    }
    
    func selectCategory() {
        let lastId = categoryItemView.selectedCategory?.erpCategoryId
        SceneManager.singleChoiceCategory(defaultId: lastId) {[weak self] model in
            self?.categoryItemView.selectedCategory = model
            self?.selectCategoryBlock?(model)
        }
    }
    
    func handleSelectFrom() {
        let typeList = CommonDataManager.shared.getDictList(type: .business_product_source)
        let optionList = typeList.map({ $0.dictLabel })
        ERPAlertController.showOptionsSheet(title: "商品来源", optionList: optionList) { index in
            self.sourceItemView.selectedDictModel = typeList[index]
        }
    }
    
}
