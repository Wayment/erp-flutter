//
//  WarehouseViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class WarehouseViewController: BaseViewController {
    
    private var searchText: String?
    private var orderType: WarehouseFilterType = .none
    private var orderTypeIsAsc: Bool?
    
    private lazy var navigationBar: WarehouseNavigationBar = {
        let view = WarehouseNavigationBar()
        return view
    }()
    
    private lazy var fileterView: WarehouseFilterView = {
        let view = WarehouseFilterView()
        return view
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmButton.setTitle("创建仓库", for: .normal)
        view.confirmButton.titleLabel?.font = .regular(15)
        view.confirmButton.setImage(UIImage(named: "warehouse_tool_create"), for: .normal)
        view.confirmButton.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 6)
        view.isHidden = true
        return view
    }()
    
    
    private var dataList: [WarehouseModel] = []
    
    private lazy var collectionView: RefreshCollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .vertical
        flowLayout.itemSize = CGSize(width: ScreenHelper.minLength-32, height: 126)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 0
        
        let collectionView = RefreshCollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.alwaysBounceVertical = true
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.contentInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        collectionView.rd.register(reusableCell: WarehouseViewCell.self)
        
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
        
        if UserManager.shared.permission.warehouse.add {
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if isFirstDidAppear {
            collectionView.refreshHeader?.beginRefreshing()
        } else {
            loadData(isMore: false)
        }
    }

}

private extension WarehouseViewController {
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(collectionView)
        view.addSubview(fileterView)
        view.addSubview(bottomView)
        view.addSubview(navigationBar)
        navigationBar.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarMaxY)
        }
        fileterView.snp.makeConstraints { make in
            make.top.equalTo(navigationBar.snp.bottom)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        bottomView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalTo(ScreenHelper.safeBottomMargin+68)
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(fileterView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top)
        }
    }

    func setupBind() {
        navigationBar.searchView.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.searchText = text
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleCreateOrEdit(nil)
        }).disposed(by: rx.disposeBag)

        fileterView.selectOrderTypeRelay.subscribe(onNext: {[weak self] (orderType, isAsc) in
            self?.orderType = orderType
            self?.orderTypeIsAsc = isAsc
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIWarehouse.list(page: collectionView.askPage,
                          orderType: orderType,
                          isAsc: orderTypeIsAsc,
                          searchName: searchText).subscribe {[weak self] list in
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
    
    func handleMove(_ model: WarehouseModel) {
        let vc = GoodsSelectViewController()
        vc.isMulti = true
        vc.filetrBody.localIsOnlyOn = true
        vc.filetrBody.erpWarehouseIds = "\(model.erpWarehouseId)"
        vc.multiChoiceGoodsCompletion = {[weak self] goodsList in
            let moveVC = WarehouseMoveConfirmViewController()
            moveVC.dataList = goodsList
            self?.navigationController?.pushViewController(moveVC, animated: true)
        }
        
        let navic = UINavigationController(rootViewController: vc)
        navic.modalPresentationStyle = .fullScreen
        navigationController?.present(navic, animated: true)
    }
    
    func handleDelete(_ model: WarehouseModel, indexPath: IndexPath) {
        ERPAlertController.showConfirm(title: "是否确定删除当前仓库？", confirmHandler:  { _ in
            self.doDelete(model, indexPath: indexPath)
        })
    }
    
    func doDelete(_ model: WarehouseModel, indexPath: IndexPath) {
        ToastManager.showLoading()
        APIWarehouse.delete(model.erpWarehouseId).subscribe {[weak self] _ in
            ToastManager.showSuccess("删除成功")
            self?.dataList.remove(at: indexPath.item)
            self?.collectionView.reloadData()
        } onFailure: { err in
            ToastManager.showError(err.toastText)
        }.disposed(by: rx.disposeBag)
    }

    func handleCreateOrEdit(_ model: WarehouseModel?) {
        let vc = WarehouseEditViewController()
        vc.editId = model?.erpWarehouseId
        navigationController?.pushViewController(vc, animated: true)
    }
    
}


extension WarehouseViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: WarehouseViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.moveBlock = {[weak self] in
            self?.handleMove(model)
        }
        cell.deleteBlock = {[weak self] in
            self?.handleDelete(model, indexPath: indexPath)
        }
        cell.editBlock = {[weak self] in
            self?.handleCreateOrEdit(model)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
    
}
