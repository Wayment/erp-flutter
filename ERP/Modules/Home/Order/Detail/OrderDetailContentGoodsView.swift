//
//  OrderDetailContentGoodsView.swift
//  ERP
//
//  Created by wyman on 2025/4/9.
//

import UIKit
import MarkhorKit
import RxRelay

class OrderDetailContentGoodsView: UIView {
    
    var changeSelectRelay = PublishRelay<(Int)>()
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            headerView.model = model
            footerView.model = model
            dataList = model.erpOrderLineList
            collectionView.reloadData()
            collectionView.snp.updateConstraints { make in
                make.height.equalTo(dataList.count.cgFloat*itemHeight)
            }
            updateContentHeightBlock?()
        }
    }
    
    var isSelectMode: Bool = false
    
    var updateContentHeightBlock: (() -> ())?
    
    private let itemHeight: CGFloat = 80
    
    var selectedGoodsIds: Set<Int> = []
    
    private lazy var headerView: OrderDetailContentGoodsHeaderView = {
        let view = OrderDetailContentGoodsHeaderView()
        return view
    }()
    
    private lazy var footerView: OrderDetailContentGoodsFooterView = {
        let view = OrderDetailContentGoodsFooterView()
        return view
    }()
    
    
    private var dataList: [OrderGoodsModel] = []
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: OrderDetailContentGoodsItemView.self)
        collectionView.rd.register(reusableCell: OrderDetailContentGoodsSelectItemView.self)
        collectionView.isScrollEnabled = false
        
        return collectionView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func selectAll(_ isSelcted: Bool) {
        if isSelcted {
            selectedGoodsIds = Set(dataList.filter({ $0.status == .complte }).map({ $0.erpProductId }))
        } else {
            selectedGoodsIds.removeAll()
        }
        collectionView.reloadData()
        changeSelectRelay.accept(selectedGoodsIds.count)
    }
}

private extension OrderDetailContentGoodsView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 6
        
        addSubview(headerView)
        addSubview(footerView)
        addSubview(collectionView)
        
        headerView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        footerView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(48)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom).offset(8)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(footerView.snp.top).offset(-8)
            make.height.equalTo(itemHeight)
        }
    }
}


extension OrderDetailContentGoodsView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if isSelectMode {
            let cell: OrderDetailContentGoodsSelectItemView = collectionView.rd.dequeueReusableCell(for: indexPath)
            let model = dataList[indexPath.item]
            cell.model = model
            cell.isCustomSelected = selectedGoodsIds.contains(model.erpProductId)
            cell.isDisableSelected = model.status == .cancle
            return cell
        } else {
            let cell: OrderDetailContentGoodsItemView = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.item]
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.mk.fullWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        guard isSelectMode else {
            SceneManager.goodsDetail(model.erpProductId)
            return
        }
        
        guard model.status == .complte else { return }
        
        if selectedGoodsIds.contains(model.erpProductId) {
            selectedGoodsIds.remove(model.erpProductId)
        } else {
            selectedGoodsIds.insert(model.erpProductId)
        }
        
        collectionView.reloadData()
        let selectedCount = selectedGoodsIds.count
        changeSelectRelay.accept(selectedCount)
    }
 
}
