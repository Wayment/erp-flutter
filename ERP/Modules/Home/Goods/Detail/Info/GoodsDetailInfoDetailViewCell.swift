//
//  GoodsDetailInfoDetailViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit


class GoodsDetailInfoDetailViewCell: UICollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            brandItemView.rightText = model.erpBrandName
            categoryItemView.rightText = model.erpCategoryName
            typeItemView.rightText = model.productType.erp.commonDataLabel(.business_product_type)
            finenessItemView.rightText = model.finenessStr
            
            goodsModelItemView.rightText = model.itemModel
            colorItemView.rightText = model.itemColor
            materialsItemView.rightText = model.material
            
            surfaceDiameterItemView.rightText = model.surfaceDiameter
            surfaceTypeItemView.rightText = model.surfaceType
            surfaceShapeItemView.rightText = model.surfaceShape
            surfaceColorItemView.rightText = model.surfaceColor

            tagView.tagList = model.attachmentTagList
            
            if model.isSurfaceCategory {
                goodsModelItemView.isHidden = true
                colorItemView.isHidden = true
                materialsItemView.isHidden = true

                surfaceDiameterItemView.isHidden = false
                surfaceTypeItemView.isHidden = false
                surfaceShapeItemView.isHidden = false
                surfaceColorItemView.isHidden = false
                
                stackView.snp.updateConstraints { make in
                    make.height.equalTo(52*8)
                }
            } else {
                goodsModelItemView.isHidden = false
                colorItemView.isHidden = false
                materialsItemView.isHidden = false

                surfaceDiameterItemView.isHidden = true
                surfaceTypeItemView.isHidden = true
                surfaceShapeItemView.isHidden = true
                surfaceColorItemView.isHidden = true
                
                stackView.snp.updateConstraints { make in
                    make.height.equalTo(52*6)
                }
            }

        }
    }
    
    var tagsUpdateHeightBlock: ((_ heigth: CGFloat) -> ())?
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var brandItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "品牌"
        view.isRequired = true
        return view
    }()
    private lazy var categoryItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "品类"
        view.isRequired = true
        return view
    }()
    private lazy var typeItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "类型"
        return view
    }()
    private lazy var finenessItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "成色"
        return view
    }()
    
    private lazy var goodsModelItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "规格型号"
        return view
    }()
    private lazy var colorItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "颜色说明"
        return view
    }()
    private lazy var materialsItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "材料说明"
        return view
    }()
    
    private lazy var surfaceDiameterItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "表径"
        view.isHidden = true
        return view
    }()
    
    private lazy var surfaceTypeItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "表扣类型"
        view.isHidden = true
        return view
    }()
    
    private lazy var surfaceShapeItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "表盘形状"
        view.isHidden = true
        return view
    }()
    
    private lazy var surfaceColorItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "表盘颜色"
        view.isHidden = true
        return view
    }()
    
    private lazy var tagView: GoodsDetailInfoRowTagsView = {
        let view = GoodsDetailInfoRowTagsView()
        view.updateHeightBlock = {[weak self] height in
            self?.tagsUpdateHeightBlock?(height)
        }
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(tagHeight: CGFloat, model: GoodsModel?) -> CGFloat {
        if let model, model.isSurfaceCategory {
            return 52 * 8 + tagHeight
        }
        return 52 * 6 + tagHeight
    }
}

private extension GoodsDetailInfoDetailViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(stackView)
        contentView.addSubview(tagView)
        stackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(52*6)
        }
        tagView.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
        }
        
        stackView.addArrangedSubview(brandItemView)
        stackView.addArrangedSubview(categoryItemView)
        stackView.addArrangedSubview(typeItemView)
        stackView.addArrangedSubview(finenessItemView)
        
        stackView.addArrangedSubview(goodsModelItemView)
        stackView.addArrangedSubview(colorItemView)
        stackView.addArrangedSubview(materialsItemView)

        stackView.addArrangedSubview(surfaceDiameterItemView)
        stackView.addArrangedSubview(surfaceTypeItemView)
        stackView.addArrangedSubview(surfaceShapeItemView)
        stackView.addArrangedSubview(surfaceColorItemView)
    }
}
