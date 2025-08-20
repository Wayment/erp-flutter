//
//  WarehouseEditRowSelectView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class WarehouseEditRowSelectView: UIView {
    
    var selectedDictBlock: ((_ model: CommonDictModel) -> ())?
    var selectedDictModel: CommonDictModel?
    
    var defalutDictValue: String = "-1"
    
    var dictList: [CommonDictModel] = [] {
        didSet {
            if dictList.count > 0 {
                var defaultIndex: Int = 0
                if let index = dictList.firstIndex(where: { $0.dictValue == defalutDictValue }) {
                    selectedDictModel = dictList[index]
                    defaultIndex = index
                }
                tagsView.selectedIndexSet = [defaultIndex]
                selectedDictModel = dictList[defaultIndex]
            }
            tagsView.dataSource = dictList.map({ $0.dictLabel })
            tagsView.reloadData()
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        return label
    }()
    
    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.minimumLineSpacing = 10;
        view.minimumInteritemSpacing = 12;
        view.isSingleSelect = true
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

private extension WarehouseEditRowSelectView {
    func setupUI() {
        backgroundColor = .white
        addSubview(titleLabel)
        addSubview(tagsView)
        
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(13)
            make.left.equalTo(90)
            make.right.equalTo(-12)
        }
        
        mk.setBottomLine(color: .lineae, left: 12)
    }

}

extension WarehouseEditRowSelectView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.imageAlignmentMode = .left
        item.contentView.backgroundColor = UIColor.clear
        item.contentPadding = 4
        item.contentInset = UIEdgeInsets(top: 3, left: 0, bottom: 3, right: 0)
        item.normalImage = UIImage(named: "common_select_normal")
        item.selectIedImage = UIImage(named: "common_select_selected")
        item.titleLabel.textColor = .t18
        item.titleLabel.font = .regular(14)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
        selectedDictBlock?(dictList[index])
        selectedDictModel = dictList[index]
    }

}
