//
//  GoodsBookCreateTagsView.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

class GoodsBookCreateTagsView: GoodsBookCreateBaseItemView {
    
    var updateHeightBlock: (() -> ())?
    
    var selectedValue: String? {
        get {
            if let selectedIndex = tagsView.selectedIndexSet.first {
                return dictList[selectedIndex].dictValue
            }
            return nil
        }
        set {
            if let value = newValue, let index = dictList.firstIndex(where: { $0.dictValue == value }) {
                tagsView.selectedIndexSet = [index]
                let tmpList = dictList
                isSetDefalutValue = true
                dictList = tmpList
            }
        }
    }
    
    var dictList: [CommonDictModel] = [] {
        didSet {
            tagsView.dataSource = dictList.map({ $0.dictLabel })
            tagsView.reloadData()
        }
    }
    
    private var isSetDefalutValue: Bool = false
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.minimumLineSpacing = 10;
        view.minimumInteritemSpacing = 8;
        view.isSingleSelect = true
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupTagsUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsBookCreateTagsView {
    func setupTagsUI() {
        mk.setConstraintSize(CGSize(width: ScreenHelper.minLength, height: 82))
        
        addSubview(tagsView)
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.right.equalTo(-16)
            make.width.equalTo(ScreenHelper.minLength-16-100)
        }

    }
}

extension GoodsBookCreateTagsView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.imageAlignmentMode = .left
        item.contentView.backgroundColor = UIColor.clear
        item.contentPadding = 4
        item.contentInset = UIEdgeInsets(top: 0, left: 2, bottom: 0, right: 2)
        item.normalImage = UIImage(named: "common_select_normal")
        item.selectIedImage = UIImage(named: "common_select_selected")
        item.titleLabel.textColor = .t18
        item.titleLabel.font = .regular(14)
    }

    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        guard !isSetDefalutValue else { return }
        let totalHeight: CGFloat = 16 + sumHeight + 16
        snp.updateConstraints { make in
            make.height.equalTo(totalHeight)
        }
        updateHeightBlock?()
    }
}
