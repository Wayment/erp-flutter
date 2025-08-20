//
//  GoodsImportImageView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportImageView: GoodsImportBasePartView {
    
    var updateHeightBlock: (() -> ())?
    
    // get
    var productImageList: [GoodsImageBody] {
        get {
            var list: [GoodsImageBody] = []
            guard let url = photoView.coverUrl else {
                return list
            }
            list.append(GoodsImageBody.mainImage(url))
            
            let imageBodyList = photoView.imageUrl.map({ GoodsImageBody.normalImage($0) })
            list.append(contentsOf: imageBodyList)
            
            return list
        }
        set {
            var sourceList: [ImportImageModel] = []
            for item in newValue {
                sourceList.append(ImportImageModel(sourceType: .image, urlString: item.imageUrl))
            }
            photoView.resetSources(sourceList)
        }
    }
    
    // set
    var originDataList: [GoodsImageModel] = [] {
        didSet {
            var sourceList: [ImportImageModel] = []
            for item in originDataList {
                sourceList.append(ImportImageModel(sourceType: .image, urlString: item.imageUrl))
            }
            photoView.resetSources(sourceList)
        }
    }
    
    var isValid: Bool = true {
        didSet {
            invalidLabel.isHidden = isValid
        }
    }
    
    private lazy var invalidLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .mainRed)
        label.isHidden = true
        label.text = "请选择一张正面主图"
        return label
    }()
    
    private lazy var dragTipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .tcc)
        label.text = "拖拽调整位置"
        return label
    }()
    
    lazy var photoView: ImportImageView = {
        let view = ImportImageView()
        view.maxImageCount = 1000
        view.updateHeightBlock = {[weak self] in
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

private extension GoodsImportImageView {
    func setupUI() {
        titleLabel.text = "商品图片"
        tipTitle = "至少一张"
        
        addSubview(invalidLabel)
        addSubview(dragTipLabel)
        addSubview(photoView)
        invalidLabel.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.right.equalTo(-14)
        }
        dragTipLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-14)
        }
        photoView.snp.makeConstraints { make in
            make.top.equalTo(44)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(-12)
        }
    }
}
