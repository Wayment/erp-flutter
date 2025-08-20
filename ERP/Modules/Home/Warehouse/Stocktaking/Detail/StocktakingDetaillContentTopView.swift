//
//  StocktakingDetaillContentTopView.swift
//  ERP
//
//  Created by wyman on 2025/4/24.
//

import UIKit
import MarkhorKit
import RxRelay

class StocktakingDetaillContentTopView: UIView {
     
    let selectWarehouseRelay = PublishRelay<Void>()
    
    var recordModel: StocktakingRecordModel? {
        didSet {
            guard let recordModel else { return }
            let nameList = recordModel.stocktakingWarehouseNames.split(separator: ",")
            fileterButton.isHidden = nameList.count <= 0
            nameLabel.text = recordModel.stocktakingWarehouseNames
        }
    }
    
    var selectedWarehoseIdsValue: String?
    
    private var warehouseList: [WarehouseModel] = []
    
    lazy var topIconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "warehouse_inventory_cell_icon"))
        return view
    }()
    
    lazy var nameLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    private lazy var fileterButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("筛选", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_tools_all"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 3)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectWarehouse()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = true
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

    func loadWarehouseList() {
        guard let stocktakingId = recordModel?.erpStocktakingId else { return }
        APIStocktaking.warehouseListInTask(stocktakingId).subscribe {[weak self] list in
            self?.warehouseList = list
        } onFailure: { _ in
            
        }.disposed(by: rx.disposeBag)
    }
}

private extension StocktakingDetaillContentTopView {
    func setupUI() {
        layer.contents = UIImage(named: "warehouse_inventory_cell_finished")?.cgImage

        addSubview(topIconView)
        addSubview(nameLabel)
        addSubview(fileterButton)
        topIconView.snp.makeConstraints { make in
            make.top.equalTo(13)
            make.left.equalTo(12)
            make.width.height.equalTo(16)
        }
        nameLabel.snp.makeConstraints { make in
            make.centerY.equalTo(topIconView)
            make.left.equalTo(33)
        }
        fileterButton.snp.makeConstraints { make in
            make.centerY.equalTo(topIconView)
            make.right.equalTo(-12)
        }
    }
    
    func handleSelectWarehouse() {
        
        let topInset = ScreenHelper.navigationBarMaxY+88
        let dictList = warehouseList.map({ $0.toDictModel() })
        GoodsListPartFilterViewController.showDict(lastIds: selectedWarehoseIdsValue,
                                                   dictList: dictList,
                                                   topInset: topInset) {[weak self] ids in
            self?.selectedWarehoseIdsValue = ids
            self?.selectWarehouseRelay.accept(Void())
        }
        
    }
}
