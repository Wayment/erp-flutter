//
//  GoodsListFullFilterTagsViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit

class GoodsListFullFilterTagsViewCell: GoodsListFullFilterBaseViewCell {
    
    var selectedDictValueIds: String? {
        if selectedDictValueSet.count > 0 {
            return selectedDictValueSet.joined(separator: ",")
        }
        return nil
    }
    
    var selectedDictValueSet: Set<String> = []
    
    /// ，号拼接是预设值
    var defalutSelectedIdsString: String? {
        didSet {
            let idList = defalutSelectedIdsString?.split(separator: ",").map(String.init) ?? []
            selectedDictValueSet = Set(idList)
        }
    }
    
    /// 是否单选模式，默认false
    var isSingleSelect: Bool = false
    
    weak var superScrollView: AutoLayoutScrollView?
    
    private var expandHeight: CGFloat = 52 + 97
    private var shrinkHeight: CGFloat = 52
    
    private var dataList: [GoodsListFullFilterTagsModel] = []
    
    private lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("展开", for: .normal)
        btn.setTitle("收起", for: .selected)
        btn.setImage(UIImage(named: "filter_expand_down"), for: .normal)
        btn.setImage(UIImage(named: "filter_expand_up"), for: .selected)
        btn.setTitleColor(.ta9, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.isSelected = true
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.expandButton.isSelected = !self.expandButton.isSelected
            self.handleChangeExpand(self.expandButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 85, height: 25)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.isScrollEnabled = false
        collectionView.rd.register(reusableCell: GoodsListFullFilterTagsItemCell.self)
        
        return collectionView
    }()
    
    init(filterType: GoodsListFullFilterType, superScrollView: AutoLayoutScrollView?) {
        super.init(filterType: filterType)
        self.superScrollView = superScrollView
        setupUI()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func clearSelected() {
        super.clearSelected()
        selectedDictValueSet.removeAll()
        collectionView.reloadData()
    }
}

private extension GoodsListFullFilterTagsViewCell {
    func setupUI() {
        backgroundColor = .clear
        
        addSubview(expandButton)
        addSubview(collectionView)
        expandButton.snp.makeConstraints { make in
            make.centerY.equalTo(titleLabel)
            make.right.equalTo(-12)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(10)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(-6)
        }
        
        dataList = GoodsFilterDataManager.shared.dictListForFullType(filterType).map({ GoodsListFullFilterTagsModel(dictModel: $0) })
        switch filterType {
        case .brand, .category:
            dataList.append(GoodsListFullFilterTagsModel.allModel(filterType))
        default:
            break
        }
        
        let line = ceil(dataList.count.cgFloat/3)
        expandHeight = 16 + 20 + 10 + line * 25 + 6
        if line > 1 {
            expandHeight += (line-1) * 12
        }
        mk.setConstraintSize(CGSize(width: 300, height: expandHeight))
    }
    
    func handleChangeExpand(_ isExpand: Bool) {
        let height = isExpand ? expandHeight : shrinkHeight
        snp.updateConstraints { make in
            make.height.equalTo(height)
        }
        collectionView.isHidden = !isExpand
        superScrollView?.customLayoutScrollView()
    }
}

extension GoodsListFullFilterTagsViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsListFullFilterTagsItemCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.isCustomSelected = false
        if let dictModel = model.dictModel {
            cell.isCustomSelected = selectedDictValueSet.contains(dictModel.dictValue)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        guard let dictModel = model.dictModel else {
            switch model.allType {
            case .brand:
                let ids = selectedDictValueSet.compactMap({ Int($0) })
                SceneManager.multiChoiceBrand(defaultIds: ids) {[weak self] brandList in
                    let values = brandList.map({ "\($0.erpBrandId)" })
                    self?.selectedDictValueSet = Set(values)
                    collectionView.reloadData()
                }
            case .category:
                let ids = selectedDictValueSet.compactMap({ Int($0) })
                SceneManager.multiChoiceCategory(defaultIds: ids) {[weak self] models in
                    let valuse = models.map({ "\($0.erpCategoryId)" })
                    self?.selectedDictValueSet = Set(valuse)
                    collectionView.reloadData()
                }
            default:
                break
            }
            return
        }
        if isSingleSelect {
            selectedDictValueSet.removeAll()
            selectedDictValueSet.insert(dictModel.dictValue)
            collectionView.reloadData()
        } else {
            if selectedDictValueSet.contains(dictModel.dictValue) {
                selectedDictValueSet.remove(dictModel.dictValue)
            } else {
                selectedDictValueSet.insert(dictModel.dictValue)
            }
            if let cell = collectionView.cellForItem(at: indexPath) as? GoodsListFullFilterTagsItemCell {
                cell.isCustomSelected = selectedDictValueSet.contains(dictModel.dictValue)
            }
        }
    }
}


fileprivate class GoodsListFullFilterTagsItemCell: UICollectionViewCell, Reusable {
    
    var model: GoodsListFullFilterTagsModel? {
        didSet {
            guard let model else { return }
            if let dictModel = model.dictModel {
                itemButton.setTitle(dictModel.dictLabel, for: .normal)
            } else {
                var title: String?
                switch model.allType {
                case .brand:
                    title = "全部品牌 >"
                case .category:
                    title = "全部分类 >"
                default:
                    break
                }
                itemButton.setTitle(title, for: .normal)
            }
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            itemButton.isSelected = isCustomSelected
        }
    }
    
    lazy var itemButton: OptionSelectedButton = {
        let view = OptionSelectedButton()
        view.isUserInteractionEnabled = false
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        contentView.addSubview(itemButton)
        itemButton.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
}

struct GoodsListFullFilterTagsModel {
    var isAll: Bool = false
    var dictModel: CommonDictModel?
    var allType: GoodsListFullFilterType = .brand
    
    static func allModel(_ type: GoodsListFullFilterType) -> GoodsListFullFilterTagsModel {
        var model = GoodsListFullFilterTagsModel()
        model.isAll = true
        model.allType = type
        return model
    }
}
