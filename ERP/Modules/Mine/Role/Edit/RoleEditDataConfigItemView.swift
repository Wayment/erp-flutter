//
//  RoleEditDataConfigItemView.swift
//  ERP
//
//  Created by wyman on 2025/3/20.
//

import UIKit
import MarkhorKit

enum RoleDataConfigItemType {
    case outboundRole
    case salesPriceRole
    case transactionPriceRole
    case costPriceRole
    case counterPriceRole
    case tradePriceRole
    case productRole
    case pendingListingRole
    case clientRole
    
    var title: String {
        switch self {
        case .outboundRole:
            return "销售数据"
        case .salesPriceRole:
            return "销售价数据"
        case .transactionPriceRole:
            return "成交价数据"
        case .costPriceRole:
            return "成本价数据"
        case .counterPriceRole:
            return "专柜价数据"
        case .tradePriceRole:
            return "同行价数据"
        case .productRole:
            return "商品数据"
        case .pendingListingRole:
            return "待上架商品"
        case .clientRole:
            return "客户数据"
        }
    }
    
    var titleSescribe: String {
        switch self {
        case .outboundRole:
            return "(控制“出库记录”的查看范围)"
        case .salesPriceRole:
            return "(控制“出库记录”“商品管理”的查看范围)"
        case .transactionPriceRole:
            return "(控制“出库记录”查看范围)"
        case .costPriceRole:
            return "(控制“出库记录”“商品管理”的查看范围)"
        case .counterPriceRole:
            return "(控制“商品管理”的查看范围)"
        case .tradePriceRole:
            return "(控制“商品管理”的查看范围)"
        case .productRole:
            return "(控制“商品管理”的查看范围)"
        case .pendingListingRole:
            return "(是否可查看待上架商品)"
        case .clientRole:
            return "(控制“商品管理”“出库记录”的查看范围）"
        }
    }
}

class RoleEditDataConfigItemView: UIView {
    
    var updateHeightBlock: ((_ isManual: Bool) -> ())?
    
    var dataList: [CommonDictModel] = [] {
        didSet {
            tagsView.dataSource = dataList.map({ $0.dictLabel })
            tagsView.reloadData()
        }
    }
    
    var defalutSingleDictValue: Int = -1 {
        didSet {
            guard defalutSingleDictValue >= 0 else { return }
            for (index, item) in dataList.enumerated() {
                if defalutSingleDictValue == Int(item.dictValue) {
                    tagsView.selectedIndexSet.insert(index)
                    break
                }
            }
            tagsView.dataSource = dataList.map({ $0.dictLabel })
            tagsView.reloadData()
        }
    }
    
    var defalutIndexList: [Int]? {
        didSet {
            guard let defalutIndexList, defalutIndexList.count > 0 else { return }
            tagsView.selectedIndexSet = Set(defalutIndexList)
            setupClinetData()
        }
    }
    
    private var baseHeight: CGFloat = 52 + 16
    private var tagsHeight: CGFloat = 44
    
    var itemType: RoleDataConfigItemType
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        let attr1 = NSAttributedString(string: "\(itemType.title)：", font: .medium(14), textColor: .t11)
        let attr2 = NSAttributedString(string: "\(itemType.titleSescribe)", font: .regular(12), textColor: .t11)
        label.attributedText = attr1 + attr2
        return label
    }()
    
    private lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("展开", for: .normal)
        btn.setTitle("收回", for: .selected)
        btn.isSelected = true
        btn.setTitleColor(.hex(0x3E7EEC), for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.expandButton.isSelected = !self.expandButton.isSelected
            self.handleExpand(self.expandButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    

    private lazy var tagsView: LJTagsView = {
        let view = LJTagsView()
        view.backgroundColor = .white
        view.tagsViewDelegate = self
        view.tagsViewContentInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
        view.minimumLineSpacing = 6;
        view.minimumInteritemSpacing = 8;
        view.isSingleSelect = true
        return view
    }()
    
    init(itemType: RoleDataConfigItemType) {
        self.itemType = itemType
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupClinetData() {
        tagsView.isSingleSelect = false
        tagsView.dataSource = ["商品来源客户数据", "销售客户数据"]
        tagsView.reloadData()
    }
    
    
    
    func getSelectedDictData() -> [CommonDictModel] {
        var list: [CommonDictModel] = []
        for (index, item) in dataList.enumerated() {
            if tagsView.selectedIndexSet.contains(index) {
                list.append(item)
            }
        }
        return list
    }
    
    func getClientData() -> (Int, Int) {
        let productSourceCustomerRole = tagsView.selectedIndexSet.contains(0) ? 1 : 0
        let salesCustomerRole = tagsView.selectedIndexSet.contains(1) ? 1 : 0
        return (productSourceCustomerRole, salesCustomerRole)
    }
}

private extension RoleEditDataConfigItemView {
    func setupUI() {
        snp.makeConstraints { make in
            make.height.equalTo(baseHeight+tagsHeight)
        }
        addSubview(titleLabel)
        addSubview(expandButton)
        addSubview(tagsView)
        mk.setBottomLine(color: .lineae)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(16)
        }
        expandButton.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        tagsView.snp.makeConstraints { make in
            make.top.equalTo(52)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
        }
    }
    
    func handleExpand(_ isExpand: Bool) {
        var totalHeight: CGFloat = baseHeight-16
        tagsView.isHidden = true
        if isExpand {
            tagsView.isHidden = false
            totalHeight = baseHeight+tagsHeight
        }
        snp.updateConstraints { make in
            make.height.equalTo(totalHeight)
        }
        layoutIfNeeded()
        updateHeightBlock?(true)
    }
}

extension RoleEditDataConfigItemView: LJTagsViewProtocol {
    
    func tagsViewUpdatePropertyModel(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        item.imageAlignmentMode = .left
        item.contentView.backgroundColor = UIColor.clear
        item.contentInset = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        item.normalImage = UIImage(named: "square_select_normal")
        item.selectIedImage = UIImage(named: "square_select_selected")
        item.titleLabel.textColor = .t44
        item.titleLabel.font = .regular(14)
    }
    
    func tagsViewItemTapAction(_ tagsView: LJTagsView, item: TagsPropertyModel, index: NSInteger) {
        DDLogDebug("tagsViewItemTapAction index:\(index) isSelcted:\(item.isSelected)")
    }
    
    func tagsViewUpdateHeight(_ tagsView: LJTagsView, sumHeight: CGFloat) {
        tagsHeight = sumHeight
        snp.updateConstraints { make in
            make.height.equalTo(baseHeight+tagsHeight)
        }
        layoutIfNeeded()
        updateHeightBlock?(false)
    }
    
}
