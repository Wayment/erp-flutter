//
//  WarehouseMoveLogDetailHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/21.
//

import UIKit
import MarkhorKit

class WarehouseMoveLogDetailHeaderView: UICollectionReusableView, Reusable {
    
    var revocateBlock: (() -> ())?
    
    var model: WarehouseMoveRecordModel? {
        didSet {
            guard let model else { return }
            toLabel.rightText = "\(model.targetWarehouseName)"
            nameLabel.rightText = "\(model.createBy)"
            countLabel.rightText = "\(model.moveProductNum)"
            timeLabel.rightText = "\(model.createTime)"
        }
    }
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        view.backgroundColor = .white
        return view
    }()
    
    
    private lazy var toolView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    private lazy var toLabel: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t7f, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "目标仓库"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    private lazy var nameLabel: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t7f, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "操作人"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    private lazy var countLabel: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t7f, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "商品合计"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    private lazy var timeLabel: PairRepulsionLabel = {
        let view = PairRepulsionLabel.uniquePari(leftFont: .regular(14), leftColor: .t7f, rightFont: .regular(14), rightColor: .t11)
        view.leftText = "移库操作时间"
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18, text: "商品明细")
        return label
    }()
    
    private lazy var backButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("全部移回原仓", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.setImage(UIImage(named: "warehouse_move_back"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 2)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.revocateBlock?()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = !UserManager.shared.permission.move.edit
        return btn
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension WarehouseMoveLogDetailHeaderView {
    func setupUI() {
        backgroundColor = .white
        mk.setBottomLine(color: .mainBackground, height: 12)
        addSubview(stackView)
        addSubview(toolView)
        
        stackView.snp.makeConstraints { make in
            make.top.equalToSuperview()
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(204)
        }
        
        toolView.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom).offset(0)
            make.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        
        stackView.addArrangedSubview(toLabel)
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(countLabel)
        stackView.addArrangedSubview(timeLabel)
        
        toolView.addSubview(titleLabel)
        toolView.addSubview(backButton)
        
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        backButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
