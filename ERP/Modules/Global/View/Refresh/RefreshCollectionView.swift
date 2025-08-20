//
//  RefreshCollectionView.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit
import RxSwift
import NSObject_Rx
import SmartCodable

class RefreshCollectionView: UICollectionView {
    
    var refreshHeader: ERPRefreshHeader? {
        didSet {
            mj_header = refreshHeader
        }
    }
    
    var refreshFooter: ERPRefreshFooter? {
        didSet {
            mj_footer = refreshFooter
            refreshFooter?.isHidden = true
        }
    }
    
    var askOb: Single<[Any]>?

    var askPage: Int = 1
    var dataList: [Any] = []
    
    lazy var emptyView = EmptyDataView()
    
    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)
        alwaysBounceVertical = true
        //        setupRefresh()
        addSubview(emptyView)
        emptyView.snp.makeConstraints { make in
            make.top.left.width.height.equalToSuperview()
        }
        emptyView.isHidden = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupRefresh() {
        refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            guard let self = self else { return }
            self.updateAskPage(isMore: false)
            self.askOb?.subscribe(onSuccess: { list in
                self.dataList = list
                self.updateRefreshState(isMore: false, listSize: list.count)
            }, onFailure: { err in
                self.updateRefreshStateWithError(err)
            }).disposed(by: rx.disposeBag)
        })
        
        refreshFooter = ERPRefreshFooter(refreshingBlock: { [weak self] in
            guard let self = self else { return }
            self.updateAskPage(isMore: true)
            self.askOb?.subscribe(onSuccess: { list in
                self.dataList.append(list)
                self.updateRefreshState(isMore: false, listSize: list.count)
            }, onFailure: { err in
                self.updateRefreshStateWithError(err)
            }).disposed(by: self.rx.disposeBag)
        })
    }

    /// 更新页数
    func updateAskPage(isMore: Bool) {
        if isMore {
            askPage += 1
        } else {
            askPage = 1
        }
    }
    
    /// 更新
    func updateRefreshState(isMore: Bool, listSize: Int, pageSize: Int = APIConfig.pageSize) {
        if isMore {
            updateFooterState(listSize: listSize, pageSize: pageSize)
        } else {
            updateHeaderState(listSize: listSize, pageSize: pageSize)
        }
    }

    /// 更新下拉
    func updateHeaderState(listSize: Int, pageSize: Int = APIConfig.pageSize) {
        refreshHeader?.endRefreshing()
        refreshFooter?.isHidden = listSize == 0
        if listSize < pageSize {
            refreshFooter?.state = .noMoreData
        } else {
            refreshFooter?.state = .idle
        }
        emptyView.isHidden = listSize > 0
    }
    
    /// 更新上拉
    func updateFooterState(listSize: Int, pageSize: Int = APIConfig.pageSize) {
        if listSize < pageSize {
            refreshFooter?.endRefreshingWithNoMoreData()
        } else {
            refreshFooter?.endRefreshing()
        }
    }
    
    /// 错误处理
    func updateRefreshStateWithError(_ error: Error) {
        refreshHeader?.endRefreshing()
        refreshFooter?.endRefreshing()
    }
}
