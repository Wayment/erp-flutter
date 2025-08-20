//
//  GoodsLogsViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import JXPagingView

class GoodsLogsViewController: BaseViewController {
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
    
    private lazy var headerView: LogsHeaderView = {
        let view = LogsHeaderView()
        return view
    }()
    
    private var dataList: [RemoteLogModel] = []
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: ScreenHelper.bounds, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12+ScreenHelper.safeBottomMargin, right: 12)
        collectionView.rd.register(reusableCell: GoodsLogViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top
        
        return collectionView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData(isMore: false)
    }

}

private extension GoodsLogsViewController {
    func setupUI() {
        view.addSubview(headerView)
        view.addSubview(collectionView)
        headerView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }
    }

    func setupBind() {
        headerView.searchRelay.subscribe(onNext: {[weak self] _ in
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        headerView.changeDateRelay.subscribe(onNext: {[weak self] _ in
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APILog.goodsList(page: collectionView.askPage,
                         goodsName: headerView.searchText,
                         date: headerView.selectedDate).subscribe {[weak self] list in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: list)
            } else {
                self.dataList = list
            }
            self.collectionView.updateRefreshState(isMore: isMore, listSize: list.count)
            self.collectionView.reloadData()
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
}

extension GoodsLogsViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsLogViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let model = dataList[indexPath.item]
        let itemHeight: CGFloat = GoodsLogViewCell.cellHeight(model)
        return CGSize(width: collectionView.mk.fullWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}

extension GoodsLogsViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
    func listView() -> UIView {
        return view
    }
    
    func listScrollView() -> UIScrollView {
        return collectionView
    }
    
    func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> ()) {
        listViewDidScrollCallback = callback
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }
}
