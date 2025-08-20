//
//  OrderLogViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/15.
//

import UIKit
import MarkhorKit

class OrderLogViewController: BaseViewController {
    
    private let order: OrderModel
    
    private var dataList: [RemoteLogModel] = []
    
    private lazy var headerView: OrderLogHeaderView = {
        let view = OrderLogHeaderView()
        view.order = order
        return view
    }()
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12+ScreenHelper.safeBottomMargin, right: 12)
        collectionView.rd.register(reusableCell: OrderLogViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top
        
        return collectionView
    }()
    
    init(order: OrderModel) {
        self.order = order
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "操作记录"
        setupUI()
        setupBind()
        loadData(isMore: false)
    }

}

private extension OrderLogViewController {
    func setupUI() {
        view.addSubview(headerView)
        view.addSubview(collectionView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(12+44+12)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }
    }

    func setupBind() {
    
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIOrder.logRecord(order.erpOrderId).subscribe {[weak self] list in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: list)
            } else {
                self.dataList = list
            }
            self.collectionView.updateRefreshState(isMore: isMore, listSize: 1)
            self.collectionView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
}

extension OrderLogViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: OrderLogViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let model = dataList[indexPath.item]
        let itemHeight: CGFloat = OrderLogViewCell.cellHeight(model)
        return CGSize(width: collectionView.mk.fullWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}
