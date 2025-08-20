//
//  StocktakingDetaillViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import UIKit
import MarkhorKit

class StocktakingDetaillViewController: BaseViewController {
    
    private let recordModel: StocktakingRecordModel
    
    private lazy var headerView: StocktakingDetaillHeaderView = {
        let view = StocktakingDetaillHeaderView()
        view.model = recordModel
        return view
    }()
    
    private lazy var contentView: StocktakingDetaillContentView = {
        let view = StocktakingDetaillContentView(recordModel: recordModel)
        return view
    }()
    
    private lazy var bottomToolsView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .doubleConfirm)
        view.confirmTitle = "扫码盘点"
        view.cancleTitle = "搜索盘点"
//        view.isHidden = recordModel.status == .end
        return view
    }()
    
    init(recordModel: StocktakingRecordModel) {
        self.recordModel = recordModel
        super.init(nibName: nil, bundle: nil)
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        
        contentView.updateStatus(.should)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        guard isFirstDidAppear else { return }
        contentView.loadData(isMore: false)
    }

}

private extension StocktakingDetaillViewController {
    func setupUI() {
        title = "盘点列表"
        view.addSubview(headerView)
        view.addSubview(contentView)
        view.addSubview(bottomToolsView)
        headerView.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY+12)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(64)
        }
        contentView.snp.makeConstraints { make in
            make.top.equalTo(headerView.snp.bottom).offset(12)
            make.left.right.equalToSuperview().inset(12)
            make.bottom.equalTo(bottomToolsView.snp.top).offset(-20)
        }
        bottomToolsView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        headerView.selectTaskStatusRelay.subscribe(onNext: {[weak self] status in
            self?.contentView.updateStatus(status)
        }).disposed(by: rx.disposeBag)
        
        contentView.updateRecordModelRelay.subscribe {[weak self] detail in
            self?.headerView.model = detail
        }.disposed(by: rx.disposeBag)
        
        bottomToolsView.cancleRelay.subscribe(onNext: {[weak self] in
            self?.toSearchPage()
        }).disposed(by: rx.disposeBag)
        
        bottomToolsView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.toScanCode()
        }).disposed(by: rx.disposeBag)
    }
    
    func toSearchPage() {
        let vc = StocktakingSearchViewController(stocktakingId: recordModel.erpStocktakingId)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func toScanCode() {
        SceneManager.qrCodeScanGoods {[weak self] result in
            self?.askStocktaking(result)
        }
    }
    
    func askStocktaking(_ goods: GoodsModel) {
        StocktakingConfirmViewController.outConfirm(goods: goods,
                                                    stocktakingId: recordModel.erpStocktakingId) { [weak self] _ in
            self?.contentView.updateHeaderPannel()
        }
    }
}
