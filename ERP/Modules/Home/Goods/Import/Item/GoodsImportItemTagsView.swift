//
//  GoodsImportItemTagsView.swift
//  ERP
//
//  Created by wyman on 2025/1/20.
//

import UIKit
import MarkhorKit

class GoodsImportItemTagsView: GoodsImportItemBaseView {
    
    var updateHeightBlock: ((_ height: CGFloat) -> ())?
    
    /// 字符串拼接的id
    var defalutCodeString: String = "" {
        didSet {
            guard defalutCodeString.count > 0 else { return }
            let list = defalutCodeString.split(separator: ",")
            var selctedIndexs: [Int] = []
            for idStr in list {
                if let index = dictList.firstIndex(where: { $0.dictValue == idStr }) {
                    selctedIndexs.append(index)
                }
            }
            tagsView.selectedIndexSet = Set(selctedIndexs)
            changeSelectedCount()
            let tempList = dictList
            self.dictList = tempList
        }
    }
    
    var selectedDictValues: [String] {
        var values: [String] = []
        for (index, model) in dictList.enumerated() {
            if tagsView.selectedIndexSet.contains(index) {
                values.append(model.dictValue)
            }
        }
        return values
    }
    
    var dictList: [CommonDictModel] = [] {
        didSet {
//            if dictList.count > 0 {
//                var defaultIndex: Int = 0
//                if let index = dictList.firstIndex(where: { $0.dictValue == defalutDictValue }) {
//                    selectedDictModel = dictList[index]
//                    defaultIndex = index
//                }
//                tagsView.selectedIndexSet = [defaultIndex]
//                selectedDictModel = dictList[defaultIndex]
//            }
            tagsView.dataSource = dictList.map({ $0.dictLabel })
            tagsView.reloadData()
        }
    }
    
    private lazy var countTipLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11)
        return label
    }()
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
        view.minimumLineSpacing = 8;
        view.minimumInteritemSpacing = 8;
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        changeSelectedCount()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsImportItemTagsView {
    
    func setupUI() {
        titleLabel.snp.remakeConstraints { make in
            make.top.equalTo(14)
            make.left.equalTo(20)
        }
        
        addSubview(countTipLabel)
        addSubview(tagsView)
        countTipLabel.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-14)
        }
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(46)
            make.left.right.equalToSuperview().inset(0)
            make.bottom.equalTo(-16)
        }
    }
    
    func changeSelectedCount() {
        let attr1 = NSAttributedString(string: "已选", font: .regular(14), textColor: .t11)
        let attr2 = NSAttributedString(string: "\(tagsView.selectedIndexSet.count)", font: .regular(14), textColor: .theme)
        let attr3 = NSAttributedString(string: "个", font: .regular(14), textColor: .t11)
        countTipLabel.attributedText = attr1+attr2+attr3
    }
    
}

extension GoodsImportItemTagsView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.contentView.backgroundColor = .hex(0xF0F0F0)
        item.titleLabel.font = .regular(14)
        item.contentInset = UIEdgeInsets(top: 4, left: 6, bottom: 4, right: 6)
        
        item.isSelectBorderType = true
        item.contentView.layer.borderWidth = 1
        item.normalTextColor = .t44
        item.selectedTextColor = .theme
        item.normalBorderColor = .hex(0xF0F0F0)
        item.selectedBorderColor = .theme
        item.normalBackgroundColor = .hex(0xF0F0F0)
        item.selectedBackgroundColor = .hex(0xF6FAFF)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
        changeSelectedCount()
    }
    
    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        let height: CGFloat = 46 + sumHeight + 16
        updateHeightBlock?(height)
    }
    
}
