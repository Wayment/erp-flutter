//
//  OrderListViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit


class OrderListViewCell: UICollectionViewCell, Reusable {
    
    var model: OrderModel? {
        didSet {
            guard let model else { return }
            headerView.model = model
            bottomView.model = model
            dataList = model.erpOrderLineList
            collectionView.reloadData()
        }
    }
    
    private lazy var headerView: OrderListViewCellHeaderView = {
        let view = OrderListViewCellHeaderView()
        return view
    }()
    private lazy var bottomView: OrderListViewCellFooterView = {
        let view = OrderListViewCellFooterView()
        return view
    }()
    
    
    private var dataList: [OrderGoodsModel] = []
    private static let itemWH: CGFloat = 64
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        flowLayout.itemSize = CGSize(width: Self.itemWH, height: Self.itemWH)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 10
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: OrderListViewGoodsCell.self)
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
        
        return collectionView
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight(_ order: OrderModel) -> CGFloat {
        return 60 + Self.itemWH + 124
    }
}

private extension OrderListViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(headerView)
        contentView.addSubview(bottomView)
        contentView.addSubview(collectionView)
        
        headerView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(88)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(60)
            make.left.right.equalToSuperview()
            make.height.equalTo(Self.itemWH)
        }
        
        contentView.mk.addTapGesture {[weak self] _ in
            guard let orderId = self?.model?.erpOrderId else { return }
            SceneManager.orderDetail(orderId)
        }
    }
}


extension OrderListViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: OrderListViewGoodsCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }

}
