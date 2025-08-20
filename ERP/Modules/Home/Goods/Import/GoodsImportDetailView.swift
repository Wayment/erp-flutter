//
//  GoodsImportDetailView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportDetailView: GoodsImportBasePartView {
    
    var updateHeightBlock: (() -> ())?
    
    var currentSelectedCategory: GoodsCategoryModel? {
        didSet {
            updateItems(isSurface: currentSelectedCategory?.isSurface ?? false)
        }
    }
    
    var attachDictList: [CommonDictModel] = [] {
        didSet {
            attachmentView.dictList = attachDictList
        }
    }
    
    lazy var typeItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.isRequired = true
        view.titleLabel.text = "类型"
        view.selectBlock = {[weak self] in
            self?.handleSelectType()
        }
        view.selectedDictModel = CommonDataManager.shared.getDictList(type: .business_product_type).first
        return view
    }()
    
    lazy var finenessItemView: GoodsImportItemSelectView = {
        let view = GoodsImportItemSelectView()
        view.titleLabel.text = "商品成色"
        view.selectBlock = {[weak self] in
            self?.handleSelectLevel()
        }
        return view
    }()
    lazy var storeNoItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "店铺货编"
        view.textField.placeholder = "请输入店铺货编"
        view.textField.keyboardType = .namePhonePad
        view.isRequired = true
        view.invalidTipText = "请输入店铺货编"
        return view
    }()
    lazy var goodsCountItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "商品数量"
        view.textField.placeholder = "请输入商品数量"
        view.textField.text = "1"
        view.textField.keyboardType = .numberPad
        return view
    }()
    lazy var specItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "规格型号"
        view.textField.placeholder = "请输入规格型号"
        return view
    }()
    lazy var colorItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "商品颜色"
        view.textField.placeholder = "请输入商品颜色"
        return view
    }()
    lazy var materialsNameItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "材料说明"
        view.textField.placeholder = "请输入材料说明"
        return view
    }()
    
    lazy var surfaceDiameterItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "表径"
        view.textField.placeholder = "请输入表径"
        view.isHidden = true
        return view
    }()
    
    lazy var surfaceTypeItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "表扣类型"
        view.textField.placeholder = "请输入表扣类型"
        view.isHidden = true
        return view
    }()
    
    lazy var surfaceShapeItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "表盘形状"
        view.textField.placeholder = "请输入表盘形状"
        view.isHidden = true
        return view
    }()
    
    lazy var surfaceColorItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "表盘颜色"
        view.textField.placeholder = "请输入表盘颜色"
        view.isHidden = true
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    lazy var attachmentView: GoodsImportItemTagsView = {
        let view = GoodsImportItemTagsView()
        view.titleLabel.text = "附件情况"
        view.updateHeightBlock = {[weak self] tagsHeight in
            self?.attachmentView.snp.updateConstraints({ make in
                make.height.equalTo(tagsHeight)
            })
            self?.updateHeightBlock?()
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

private extension GoodsImportDetailView {
    func setupUI() {
        titleLabel.text = "详细信息"
        tipTitle = "为必填"
        
        addSubview(stackView)
        addSubview(attachmentView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.right.equalToSuperview()
            make.height.equalTo(52*7)
        }
        attachmentView.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(64)
            make.bottom.equalTo(0)
        }
        
        stackView.addArrangedSubview(typeItemView)
        stackView.addArrangedSubview(finenessItemView)
        stackView.addArrangedSubview(storeNoItemView)
        stackView.addArrangedSubview(goodsCountItemView)
        stackView.addArrangedSubview(specItemView)
        stackView.addArrangedSubview(colorItemView)
        
        stackView.addArrangedSubview(surfaceDiameterItemView)
        stackView.addArrangedSubview(surfaceTypeItemView)
        stackView.addArrangedSubview(surfaceShapeItemView)
        stackView.addArrangedSubview(surfaceColorItemView)

        stackView.addArrangedSubview(materialsNameItemView)
    }
    
    func handleSelectType() {
        let typeList = CommonDataManager.shared.getDictList(type: .business_product_type)
        let optionList = typeList.map({ $0.dictLabel })
        ERPAlertController.showOptionsSheet(title: "商品类型", optionList: optionList) { index in
            self.typeItemView.selectedDictModel = typeList[index]
        }
    }
    
    func handleSelectLevel() {
        let typeList = CommonDataManager.shared.getDictList(type: .business_product_fineness)
        let optionList = typeList.map({ $0.dictLabel })
        ERPAlertController.showOptionsSheet(title: "商品成色", optionList: optionList) { index in
            self.finenessItemView.selectedDictModel = typeList[index]
        }
    }
    
    func updateItems(isSurface: Bool) {
        if isSurface {
            surfaceDiameterItemView.isHidden = false
            surfaceTypeItemView.isHidden = false
            surfaceShapeItemView.isHidden = false
            surfaceColorItemView.isHidden = false
            
            specItemView.isHidden = true
            colorItemView.isHidden = true
            materialsNameItemView.isHidden = true

            stackView.snp.updateConstraints { make in
                make.height.equalTo(52*8)
            }
            updateHeightBlock?()
        } else {
            surfaceDiameterItemView.isHidden = true
            surfaceTypeItemView.isHidden = true
            surfaceShapeItemView.isHidden = true
            surfaceColorItemView.isHidden = true
            
            specItemView.isHidden = false
            colorItemView.isHidden = false
            materialsNameItemView.isHidden = false
            
            stackView.snp.updateConstraints { make in
                make.height.equalTo(52*7)
            }
            updateHeightBlock?()
        }
    }

}
