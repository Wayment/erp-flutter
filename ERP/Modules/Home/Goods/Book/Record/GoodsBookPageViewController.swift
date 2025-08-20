//
//  GoodsBookPageViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit
import JXPagingView

extension ReservationStatus {
    var name: String {
        switch self {
        case .wait:
            return "待开单"
        case .done:
            return "已开单"
        }
    }
}


class GoodsBookPageViewController: BaseViewController {
    
    var searchName: String?
    var updateStaticBlock: ((_ model: ReservationStatisticsModel) -> ())?
    private var pageStatus: ReservationStatus
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
 
    private var dataList: [ReservationModel] = []
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 10
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        collectionView.rd.register(reusableCell: GoodsBookPageWaitViewCell.self)
        collectionView.rd.register(reusableCell: GoodsBookPageDoneViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top

        return collectionView
    }()
    
    init(pageType: ReservationStatus) {
       self.pageStatus = pageType
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        askReloadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    
    func askReloadData() {
        loadData(isMore: false)
    }

}

private extension GoodsBookPageViewController {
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
    
    
    func handleChange(_ model: ReservationModel) {
        let vc = GoodsBookCreateViewController()
        vc.reservationId = model.erpReservationId
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleCancle(_ model: ReservationModel) {
        ERPAlertController.showConfirm(title: "是否确认取消预订？", confirmHandler:  {[weak self] _ in
            self?.askCancle(model)
        })
    }

    func handleConfirm(_ model: ReservationModel) {
        SceneManager.exprotGoods(reserveModel: model)
    }
    
    func askCancle(_ model: ReservationModel) {
        APIReservation.delete(model.erpReservationId).subscribe {[weak self] _ in
            ToastManager.showText("已取消")
            self?.askReloadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIReservation.list(page: collectionView.askPage, status: pageStatus, name: searchName).subscribe {[weak self] detail in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: detail.rows)
            } else {
                self.dataList = detail.rows
            }
            self.collectionView.updateRefreshState(isMore: isMore, listSize: detail.rows.count)
            self.collectionView.reloadData()
            if self.pageStatus == .wait {
                self.updateStaticBlock?(detail.statistics)
            }
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
}


extension GoodsBookPageViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if pageStatus == .wait {
            let cell: GoodsBookPageWaitViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            let model = dataList[indexPath.item]
            cell.model = model
            cell.cancleBlock = {[weak self] in
                self?.handleCancle(model)
            }
            cell.changeBlock = {[weak self] in
                self?.handleChange(model)
            }
            cell.confirmBlock = {[weak self] in
                self?.handleConfirm(model)
            }
            return cell
        } else {
            let cell: GoodsBookPageDoneViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
            cell.model = dataList[indexPath.item]
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if pageStatus == .wait {
            return CGSize(width: collectionView.mk.fullWidth, height: 136)
        } else {
            return CGSize(width: collectionView.mk.fullWidth, height: 89)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        SceneManager.bookDetail(model.erpReservationId)
    }
}


extension GoodsBookPageViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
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
