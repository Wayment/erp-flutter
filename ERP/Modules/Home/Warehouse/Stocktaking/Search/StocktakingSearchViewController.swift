//
//  StocktakingSearchViewController.swift
//  ERP
//
//  Created by wyman on 2025/3/18.
//

import UIKit
import MarkhorKit

/// 范围，1：盘点任务内。2盘点任务外.3扫码盘点
enum StocktakingSearchScopeType: Int {
    case inTask  = 1
    case outTask = 2
    case search  = 3
}

class StocktakingSearchViewController: BaseViewController {
    
    private let stocktakingId: Int
    private var dataList: [StocktakingItemModel] = []
    
    private lazy var searchView: StocktakingSearchView = {
        let view = StocktakingSearchView()
        view.searchView.placeholder = "请输入关键词"
        return view
    }()
    
    private lazy var holderView: StocktakingSearchHolderView = {
        let view = StocktakingSearchHolderView()
        return view
    }()
    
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
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        collectionView.rd.register(reusableCell: StocktakingDetaillViewCell.self)
        
        collectionView.refreshHeader = ERPRefreshHeader(refreshingBlock: {[weak self] in
            self?.loadData(isMore: false)
        })
        collectionView.refreshFooter = ERPRefreshFooter(refreshingBlock: {[weak self] in
            self?.loadData(isMore: true)
        })
        collectionView.refreshHeader?.ignoredScrollViewContentInsetTop = collectionView.contentInset.top
        
        return collectionView
    }()
    
    init(stocktakingId: Int) {
        self.stocktakingId = stocktakingId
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
        if isFirstDidAppear {
            searchView.searchView.textField.becomeFirstResponder()
            holderView.loadHistory()
        }
    }

}

private extension StocktakingSearchViewController {
    
    func setupUI() {
        title = "搜索盘点"
        view.addSubview(searchView)
        view.addSubview(collectionView)
        view.addSubview(holderView)
        searchView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(0)
        }
        holderView.snp.makeConstraints { make in
            make.top.equalTo(searchView.snp.bottom)
            make.left.bottom.right.equalToSuperview()
            
        }
    }

    func setupBind() {
        searchView.searchView.didBeginEditingRelay.subscribe(onNext: {[weak self] in
            self?.holderView.isHidden = false
        }).disposed(by: rx.disposeBag)
        searchView.editingDidEndRelay.subscribe(onNext: {[weak self] text in
            self?.holderView.isHidden = true
            self?.holderView.addHistory(text)
            self?.loadData(isMore: false)
        }).disposed(by: rx.disposeBag)
        holderView.selectHistoryTextRelay.subscribe(onNext: {[weak self] text in
            self?.searchView.searchView.textField.text = text
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData(isMore: Bool) {
        collectionView.updateAskPage(isMore: isMore)
        APIStocktaking.searchItemList(page: collectionView.askPage,
                                      stocktakingId: stocktakingId,
                                      type: holderView.scopeType,
                                      keyWord: searchView.searchText,
                                      goodsId: nil).subscribe {[weak self] list in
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
    
    func handleStocktaking(_ model: StocktakingItemModel) {
        if model.erpStocktakingDetailId > 0 {
            StocktakingConfirmViewController.confirm(stocktakingDetail: model) { [weak self] _ in
                self?.loadData(isMore: false)
            }
        } else {
            let goods = GoodsModel(erpProductId: model.erpProductId, productImage: model.productImage, productName: model.productName)
            StocktakingConfirmViewController.outConfirm(goods: goods,
                                                        stocktakingId: model.erpStocktakingId) { [weak self] _ in
                self?.loadData(isMore: false)
            }
        }
    }
}


extension StocktakingSearchViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: StocktakingDetaillViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.stocktakingBlock = {[weak self] in
            self?.handleStocktaking(model)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: collectionView.frame.width, height: 88)
    }
}
