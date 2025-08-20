//
//  StocktakingPageViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit
import JXPagingView

enum StocktakingPageType: Int, CaseIterable {
    case all
    case begin
    case end
    
    var title: String {
        switch self {
        case .all:   return "全部"
        case .begin: return "进行中"
        case .end:   return "已完成"
        }
    }
    
    var askStatus: StocktakingStatus? {
        switch self {
        case .all:   return nil
        case .begin: return .begin
        case .end:   return .end
        }
    }
}

class StocktakingPageViewController: BaseViewController {
    
    var searchName: String?
    
    private var pageType: StocktakingPageType
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
 
    private var dataList: [StocktakingRecordModel] = []
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 16
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12+ScreenHelper.safeBottomMargin, right: 12)
        collectionView.rd.register(reusableCell: StocktakingPageGoingViewCell.self)
        collectionView.rd.register(reusableCell: StocktakingPageViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top

        return collectionView
    }()
    
    init(pageType: StocktakingPageType) {
        self.pageType = pageType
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData(isMore: false)
    }
    
    func askLoadData() {
        loadData(isMore: false)
    }

}

private extension StocktakingPageViewController {
    func setupUI() {
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(0)
        }
    }

    func setupBind() {
    
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIStocktaking.taskList(page: collectionView.askPage,
                                status: pageType.askStatus,
                                names: searchName).subscribe {[weak self] list in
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
    
    func handleEnd(_ model: StocktakingRecordModel) {
        ERPAlertController.showConfirm(title: "确定结束本次盘点？", confirmHandler:  {[weak self] _ in
            self?.askEnd(model, isShowWarn: false)
        })
    }
    
    func askEnd(_ model: StocktakingRecordModel, isShowWarn: Bool) {
        ToastManager.showLoading()
        APIStocktaking.end(model.erpStocktakingId, isShowWarn: isShowWarn).subscribe {[weak self] _ in
            ToastManager.showText("已结束盘点")
            self?.loadData(isMore: false)
        } onFailure: {[weak self] err in
            ToastManager.hideLoading()
            let _err = err.asMKError
            if _err.code == 601 {
                self?.handleShowEndWarn(model, msg: _err.expectToast)
            } else {
                ToastManager.showText(err.toastText)
            }
        }.disposed(by: rx.disposeBag)
    }
    
    func handleShowEndWarn(_ model: StocktakingRecordModel, msg: String) {
        ERPAlertController.showConfirm(title: "注意", message: msg, confirmHandler:  {[weak self] _ in
            self?.askEnd(model, isShowWarn: true)
        })
    }
}

extension StocktakingPageViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let model = dataList[indexPath.item]
        if model.status == .begin {
            let cell: StocktakingPageGoingViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            let model = dataList[indexPath.item]
            cell.model = model
            cell.endBlock = {[weak self] in
                self?.handleEnd(model)
            }
            return cell
        } else {
            let cell: StocktakingPageViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.item]
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.mk.fullWidth, height: 169)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard UserManager.shared.permission.stocktaking.pd else { return }
        let model = dataList[indexPath.item]
        let vc = StocktakingDetaillViewController(recordModel: model)
        navigationController?.pushViewController(vc, animated: true)
    }
}


extension StocktakingPageViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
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
