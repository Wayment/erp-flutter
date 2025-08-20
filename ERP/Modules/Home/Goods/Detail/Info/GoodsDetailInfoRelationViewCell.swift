//
//  GoodsDetailInfoRelationViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit


class GoodsDetailInfoRelationViewCell: UICollectionViewCell, Reusable {

    var model: GoodsModel? {
        didSet {
            guard let model else { return }
            arriveItemView.rightText = model.arrivalTime
            putinTimeItemView.rightText = model.storageTime
            putawayTimeItemView.rightText = model.putOnTime
            soureItemView.rightText = model.productSourceText
            putinPersonItemView.rightText = model.userName
            
            recyclerItemView.rightText = model.recycler
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var arriveItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "到货时间"
        return view
    }()
    private lazy var putinTimeItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "入库时间"
        return view
    }()
    private lazy var putawayTimeItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "上架时间"
        return view
    }()
    private lazy var soureItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "商品来源"
        view.isRequired = true
        return view
    }()
    private lazy var putinPersonItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "入库员"
        view.isRequired = true
        return view
    }()
    
    private lazy var recyclerItemView: GoodsDetailInfoRowItemView = {
        let view = GoodsDetailInfoRowItemView()
        view.leftText = "回收员"
        view.isRequired = true
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    static func cellHeight() -> CGFloat {
        return 52 * 6
    }
}

private extension GoodsDetailInfoRelationViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        
        stackView.addArrangedSubview(arriveItemView)
        stackView.addArrangedSubview(putinTimeItemView)
        stackView.addArrangedSubview(putawayTimeItemView)
        stackView.addArrangedSubview(soureItemView)
        stackView.addArrangedSubview(putinPersonItemView)
        
        stackView.addArrangedSubview(recyclerItemView)

    }
}
