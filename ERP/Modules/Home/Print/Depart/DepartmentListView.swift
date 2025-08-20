//
//  DepartmentListView.swift
//  ERP
//
//  Created by wyman on 2025/5/10.
//

import UIKit
import MarkhorKit
import JXPagingView

class DepartmentListView: UICollectionView {
    
    var selectdItemBlock: ((_ model: DeptTreeModel) -> ())?
    
    var dataList: [DeptTreeModel] = []

    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength, height: 44)
        super.init(frame: frame, collectionViewLayout: flowLayout)
     
        rd.register(reusableCell: DepartmentListViewCell.self)
        dataSource = self
        delegate = self
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension DepartmentListView: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: DepartmentListViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectdItemBlock?(dataList[indexPath.item])
    }
}


extension DepartmentListView: JXPagingViewListViewDelegate {
    func listView() -> UIView {
        return self
    }
    
    func listScrollView() -> UIScrollView {
        return self
    }
    
    func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> ()) {
    }
    
}
