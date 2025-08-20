//
//  GoodsDetailLogViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit
import JXPagingView

extension GoodsDetailPageType {
    var operType: RemoteLogOperType {
        switch self {
        case .business:
            return .business
        case .operate:
            return .goods
        default:
            return .business
        }
    }
}

class GoodsDetailLogViewController: BaseViewController {
    
    private var goodsId: Int
    private var logPageType: GoodsDetailPageType

    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
    
    private lazy var headerView: GoodsDetailLogHeaderView = {
        let view = GoodsDetailLogHeaderView()
        return view
    }()
    
    private var dataList: [RemoteLogModel] = []
    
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
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        collectionView.rd.register(reusableCell: GoodsDetailLogViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top
        
        return collectionView
    }()
    
    init(goodsId: Int, logPageType: GoodsDetailPageType) {
        self.goodsId = goodsId
        self.logPageType = logPageType
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData(isMore: false)
    }

}

private extension GoodsDetailLogViewController {
    func setupUI() {
        view.addSubview(headerView)
        view.addSubview(collectionView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(-44)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        headerView.isHidden = true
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
        APIGoods.logList(page: collectionView.askPage,
                         goodsId: goodsId,
                         type: logPageType.operType).subscribe {[weak self] list in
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

extension GoodsDetailLogViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: GoodsDetailLogViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = dataList[indexPath.item]
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let model = dataList[indexPath.item]
        let itemHeight: CGFloat = GoodsDetailLogViewCell.cellHeight(model)
        return CGSize(width: collectionView.mk.fullWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
}

extension GoodsDetailLogViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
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
