//
//  StocktakingDetaillContentView.swift
//  ERP
//
//  Created by wyman on 2025/2/19.
//

import UIKit
import MarkhorKit
import RxRelay

class StocktakingDetaillContentView: UIView {
    
    private var recordModel: StocktakingRecordModel
    
    var taskStatus: StocktakingTaskStatus = .should
    
    let updateRecordModelRelay = PublishRelay<StocktakingRecordModel>()

    lazy var topBackView: StocktakingDetaillContentTopView = {
        let view = StocktakingDetaillContentTopView()
        view.recordModel = recordModel
        view.selectWarehouseRelay.subscribe(onNext: {[weak self] in
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private var dataList: [StocktakingItemModel] = []
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 0
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.white
        collectionView.layer.cornerRadius = 8
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.rd.register(reusableCell: StocktakingDetaillViewCell.self)
        collectionView.emptyView.placeholder = "当前无数据"
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })

        return collectionView
    }()

    init(recordModel: StocktakingRecordModel) {
        self.recordModel = recordModel
        super.init(frame: ScreenHelper.bounds)
        setupUI()
        topBackView.loadWarehouseList()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func updateStatus(_ status: StocktakingTaskStatus) {
        taskStatus = status
        loadData(isMore: false)
    }
    
    func loadData(isMore: Bool) {
        let warehouseId = topBackView.selectedWarehoseIdsValue
        collectionView.updateAskPage(isMore: isMore)
        APIStocktaking.statusItemList(recordModel.erpStocktakingId,
                                      page: collectionView.askPage,
                                      status: taskStatus,
                                      warehouseId: warehouseId).subscribe {[weak self] detail in
            guard let self = self else { return }
            if isMore {
                self.dataList.append(contentsOf: detail.detailList.rows)
            } else {
                self.dataList = detail.detailList.rows
                self.recordModel = detail
                self.updateRecordModelRelay.accept(detail)
            }
            self.collectionView.reloadData()
            self.collectionView.updateRefreshState(isMore: isMore, listSize: detail.detailList.rows.count)
            self.collectionView.emptyView.isHidden = self.dataList.count > 0
        } onFailure: {[weak self] err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
            self?.collectionView.updateRefreshStateWithError(err)
        }.disposed(by: rx.disposeBag)
    }
    
    func updateHeaderPannel() {
        let warehouseId = topBackView.selectedWarehoseIdsValue
        APIStocktaking.statusItemList(recordModel.erpStocktakingId,
                                      page: collectionView.askPage,
                                      status: taskStatus,
                                      warehouseId: warehouseId).subscribe {[weak self] detail in
            guard let self = self else { return }
            self.updateRecordModelRelay.accept(detail)
        } onFailure: { err in
            DDLogError("recordList err:\(err)")
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
}

private extension StocktakingDetaillContentView {
    func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 8
        layer.masksToBounds = true
        addSubview(topBackView)
        addSubview(collectionView)
        topBackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(51)
        }
        
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(42)
            make.left.bottom.right.equalToSuperview()
        }
        
    }

    func handleStocktaking(_ model: StocktakingItemModel, indexPath: IndexPath) {
        StocktakingConfirmViewController.confirm(stocktakingDetail: model) { [weak self] itemModel in
            if let itemModel {
                self?.dataList[indexPath.item] = itemModel
                self?.collectionView.reloadItems(at: [indexPath])
            }
            self?.updateHeaderPannel()
        }
    }
}

extension StocktakingDetaillContentView: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let model = dataList[indexPath.item]
        let cell: StocktakingDetaillViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        cell.model = model
        cell.stocktakingBlock = {[weak self] in
            self?.handleStocktaking(model, indexPath: indexPath)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = dataList[indexPath.item]
        SceneManager.goodsDetail(model.erpProductId)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: 88)
    }
}
