//
//  GoodsListFilterViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit
import RxRelay

enum GoodsListPartFilterType {
    case warehouse
    case status
    case source
    case brand
    case category
}

typealias GoodsListFilterChangeComplete = ((_ changeBody: GoodsListFilterBody) -> ())

class GoodsListPartFilterViewController: MiddlePlugViewController {
    
    
    private var filterType: GoodsListPartFilterType
    
    private var selectedDictValueSet: Set<String> = []
    
    /// ，号拼接是预设值
    private var defalutSelectedIdsString: String? {
        didSet {
            let idList = defalutSelectedIdsString?.split(separator: ",").map(String.init) ?? []
            selectedDictValueSet = Set(idList)
        }
    }
    
    var dataList: [CommonDictModel] = []
    var originFilterBody: GoodsListFilterBody = GoodsListFilterBody()
    var changeFilterComplete: GoodsListFilterChangeComplete?
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 8
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: GoodsListPartFilterViewCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
        
        return collectionView
    }()
    
    private lazy var resetButton: ThemeGrayFillButton = {
        let btn = ThemeGrayFillButton(type: .custom)
        btn.setTitle("重置", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleReset()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    init(filterType: GoodsListPartFilterType) {
        self.filterType = filterType
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

    static func showType(_ type: GoodsListPartFilterType,
                         lastBody: GoodsListFilterBody,
                         topInset: CGFloat,
                         changeComplete: GoodsListFilterChangeComplete?) {
        let vc = GoodsListPartFilterViewController(filterType: type)
        vc.originFilterBody = lastBody
        vc.changeFilterComplete = changeComplete
        vc.dataList = GoodsFilterDataManager.shared.dictListPartType(type)
        
        switch type {
        case .warehouse:
            vc.defalutSelectedIdsString = lastBody.erpWarehouseIds
        case .status:
            vc.defalutSelectedIdsString = lastBody.status
        case .source:
            vc.defalutSelectedIdsString = lastBody.productSource
        case .brand:
            vc.defalutSelectedIdsString = lastBody.erpBrandIds
        case .category:
            vc.defalutSelectedIdsString = lastBody.erpCategoryIds
        }

        vc.contentTopInset = topInset
        vc.contentHeight = 252
        vc.customShow()
    }
    
    static func showDict(lastIds: String?,
                         dictList: [CommonDictModel],
                         topInset: CGFloat,
                         changeComplete: ((String?) -> ())?) {
        let vc = GoodsListPartFilterViewController(filterType: .warehouse)
        var lastBody = GoodsListFilterBody()
        lastBody.erpWarehouseIds = lastIds
        vc.originFilterBody = lastBody
        vc.changeFilterComplete = { changeBody in
            changeComplete?(changeBody.erpWarehouseIds)
        }
        vc.dataList = dictList
        vc.defalutSelectedIdsString = lastBody.erpWarehouseIds
        vc.contentTopInset = topInset
        vc.contentHeight = 252
        vc.customShow()
    }

}

private extension GoodsListPartFilterViewController {
    
    func setupUI() {
        contentView.addSubview(collectionView)
        contentView.addSubview(resetButton)
        contentView.addSubview(confirmButton)
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
            make.bottom.equalTo(-56)
        }
        resetButton.snp.makeConstraints { make in
            make.bottom.equalTo(-16)
            make.left.equalTo(12)
            make.height.equalTo(38)
        }
        confirmButton.snp.makeConstraints { make in
            make.bottom.equalTo(-16)
            make.right.equalTo(-12)
            make.height.equalTo(38)
            make.left.equalTo(resetButton.snp.right).offset(12)
            make.width.equalTo(resetButton.snp.width)
        }
    }

    func setupBind() {
    
    }
    
    func handleReset() {
        selectedDictValueSet.removeAll()
        collectionView.reloadData()
    }
    
    func handleConfirm() {
        var body = originFilterBody
        let ids = selectedDictValueSet.joined(separator: ",")
        switch filterType {
        case .warehouse:
            body.erpWarehouseIds = ids
        case .status:
            body.status = ids
        case .source:
            body.productSource = ids
        case .brand:
            body.erpBrandIds = ids
        case .category:
            body.erpCategoryIds = ids
        }
        changeFilterComplete?(body)
        customHide()
    }
    
}

extension GoodsListPartFilterViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsListPartFilterViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.isCustomSelected = selectedDictValueSet.contains(model.dictValue)
        cell.model = model
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        switch filterType {
        case .warehouse:
            return CGSize(width: collectionView.mk.fullWidth, height: 38)
        default:
            let itemWidth = 82.scale
            return CGSize(width: itemWidth, height: 38)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        if selectedDictValueSet.contains(model.dictValue) {
            selectedDictValueSet.remove(model.dictValue)
        } else {
            selectedDictValueSet.insert(model.dictValue)
        }
        if let cell = collectionView.cellForItem(at: indexPath) as? GoodsListPartFilterViewCell {
            cell.isCustomSelected = selectedDictValueSet.contains(model.dictValue)
        }
    }
}

