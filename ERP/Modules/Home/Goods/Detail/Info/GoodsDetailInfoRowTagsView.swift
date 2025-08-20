//
//  GoodsDetailInfoRowTagsView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

class GoodsDetailInfoRowTagsView: UIView {
    
    var updateHeightBlock: ((_ height: CGFloat) -> ())?
    
    var tagList: [String] = [] {
        didSet {
            tagView.dataSource = tagList
            tagView.reloadData()
        }
    }
    
    private var cacheTagsHeight: CGFloat = 0
    
    lazy var leftLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t11, text: "附件情况")
        return label
    }()
    
    private lazy var tagView: LJTagsView = {
        let view = LJTagsView()
        view.tagsViewDelegate = self
        view.minimumLineSpacing = 8
        view.minimumInteritemSpacing = 8
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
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

private extension GoodsDetailInfoRowTagsView {
    func setupUI() {
        addSubview(leftLabel)
        addSubview(tagView)
        leftLabel.snp.makeConstraints { make in
            make.top.left.equalTo(16)
        }
        tagView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 48, left: 0, bottom: 0, right: 0))
        }
    }
}

extension GoodsDetailInfoRowTagsView: LJTagsViewProtocol {
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.contentView.backgroundColor = .hex(0xF0F0F0)
        item.contentView.layer.cornerRadius = 4.0
        item.titleLabel.textColor = .t44
        item.titleLabel.font = .regular(14)
        item.contentInset = UIEdgeInsets(top: 4, left: 6, bottom: 6, right: 6)
    }
    
    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        let totalHeight: CGFloat = sumHeight + 48 + 16
        guard ceil(totalHeight - cacheTagsHeight) > 5 else { return }
        cacheTagsHeight = totalHeight
        updateHeightBlock?(totalHeight)
    }
}

