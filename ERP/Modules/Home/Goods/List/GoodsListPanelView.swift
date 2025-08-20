//
//  GoodsListPanelView.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class GoodsListPanelView: UIView {
    
    var statisticsModel: GoodsListStatisticsModel? {
        didSet {
            guard let statisticsModel else { return }
            amountItemView.bottomLabel.text = "\(statisticsModel.storeNum)"
            costItemView.bottomLabel.text = (statisticsModel.costTotal/10000.0).dollorString()
            historyItemView.bottomLabel.text = "\(statisticsModel.hisStoreNum)"
        }
    }
    
    private lazy var contentView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.layer.contents = UIImage(named: "goods_panel_bg")?.cgImage
        return view
    }()
    
    private lazy var amountItemView: GoodsListPanelItemView = {
        let view = GoodsListPanelItemView(infoType: .stock)
        view.clickDetailBlock = {[weak self] in
            self?.toDetailPage(infoType: .stock)
        }
        return view
    }()
    
    private lazy var costItemView: GoodsListPanelItemView = {
        let view = GoodsListPanelItemView(infoType: .stockCost)
        view.clickDetailBlock = {[weak self] in
            self?.toDetailPage(infoType: .stockCost)
        }
        return view
    }()
    
    private lazy var historyItemView: GoodsListPanelItemView = {
        let view = GoodsListPanelItemView(infoType: .history)
        view.clickDetailBlock = {[weak self] in
            self?.toDetailPage(infoType: .history)
        }
        return view
    }()
    

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsListPanelView {
    func setupUI() {
        backgroundColor = .white
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 6, left: 12, bottom: 6, right: 12))
        }
        
        contentView.addArrangedSubview(amountItemView)
        contentView.addArrangedSubview(costItemView)
        contentView.addArrangedSubview(historyItemView)
    }
    
    func toDetailPage(infoType: GoodsListSheetInfoType) {
        guard let statisticsModel else { return }
        let vc = GoodsListSheetInfoViewController(infoType: infoType)
        vc.statisticsModel = statisticsModel
        vc.customPresent()
    }
}

fileprivate class GoodsListPanelItemView: UIView {
    
    var clickDetailBlock: (() -> ())?
    
    private var infoType: GoodsListSheetInfoType
    
    lazy var topLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .white)
        return label
    }()
    
    lazy var bottomLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .white)
        return label
    }()
    
    lazy var unitLabel: UILabel = {
        let label = UILabel(font: .regular(9), textColor: .white)
        return label
    }()
    
    init(infoType: GoodsListSheetInfoType) {
        self.infoType = infoType
        super.init(frame: .zero)
        
        addSubview(topLabel)
        addSubview(bottomLabel)
        addSubview(unitLabel)
        
        topLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.centerX.equalToSuperview()
        }
        bottomLabel.snp.makeConstraints { make in
            make.bottom.equalTo(-12)
            make.centerX.equalToSuperview()
        }
        unitLabel.snp.makeConstraints { make in
            make.bottom.equalTo(bottomLabel.snp.bottom)
            make.left.equalTo(bottomLabel.snp.right).offset(2)
        }
        
        switch infoType {
        case .stock:
            topLabel.text = "库存量 >"
            bottomLabel.text = "0"
            unitLabel.text = "件"
        case .history:
            topLabel.text = "历史总量 >"
            bottomLabel.text = "0"
            unitLabel.text = "件"
        case .stockCost:
            topLabel.text = "库存成本 >"
            bottomLabel.text = "0.0"
            unitLabel.text = "万"
        }
        
        mk.addTapGesture {[weak self] _ in
            self?.clickDetailBlock?()
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
}
