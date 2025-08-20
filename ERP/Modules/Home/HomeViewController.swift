//
//  HomeViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

class HomeViewController: BaseViewController {
    
    private lazy var contentView: HomeContentView = {
        let view = HomeContentView()
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        CommonDataManager.shared.reloadDictData()
        APIUser.userInfo().subscribe(onSuccess: {[weak self] info in
            self?.contentView.updateUserInfo()
        }).disposed(by: rx.disposeBag)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        ToastManager.hideLoading()
    }
    
//    override var preferredStatusBarStyle: UIStatusBarStyle {
//        return .lightContent
//    }
    
}

private extension HomeViewController {
    
    func setupUI() {
        erp.isHiddenNavigationBar = true
        view.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    func setupBind() {
        contentView.qrcodeScanRley.subscribe(onNext: {[weak self] in
            self?.handleQRCodeScan()
        }).disposed(by: rx.disposeBag)
        
        contentView.clickFeatureRelay.subscribe(onNext: {[weak self] featureType in
            self?.handleClickFeature(featureType)
        }).disposed(by: rx.disposeBag)
        
        contentView.clickSearchRelay.subscribe(onNext: {[weak self] in
            self?.handleClickSearch()
        }).disposed(by: rx.disposeBag)
    }
    
    func handleClickFeature(_ featureType: HomeFeatureType) {
        DDLogDebug("click feature:\(featureType.title)")
        switch featureType {
        case .goodsEditor:
            toGoodsListPage()
        case .goodsImport:
            toGoodsImport()
        case .goodsExport:
            toGoodsExport()
            
        case .specMove:
            toWarehouseMove()
        case .changeLog:
            toWarehouseLogs()
        case .specStatic:
            toStocktaking()
            
        case .specEditor:
            toWarehousePage()
        case .printSetting:
            toPrintSetting()
        case .goodsBook:
            toGoodsBook()
        case .exportLog:
            toExportLog()
        }
    }
    
    func handleQRCodeScan() {
        SceneManager.qrCodeScanGoods { result in
            SceneManager.goodsDetail(result.erpProductId)
        }
    }
    
    func handleClickSearch() {
        guard UserManager.shared.permission.product.list else { return }
        let vc = GoodsListViewController()
        vc.isExecuteSearch = true
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toWarehouseMove() {
        let vc = WarehouseMoveRecordViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toWarehouseLogs() {
        let vc = LogsViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toStocktaking() {
        let vc = StocktakingViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toPrintSetting() {
        let vc = PrintSettingViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toGoodsBook() {
        let vc = GoodsBookViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toExportLog() {
        let vc = FlutterOrderListViewController()
        navigationController?.pushViewController(vc, animated: true)
    }

    func toGoodsListPage() {
        let vc = GoodsListViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toGoodsImport() {
        GoodsImportViewController.createGoodsImprt()
    }
    
    func toGoodsExport() {
        SceneManager.exprotGoods()
    }
    
    func toWarehousePage() {
        let vc = FlutterWareListViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
    
}
