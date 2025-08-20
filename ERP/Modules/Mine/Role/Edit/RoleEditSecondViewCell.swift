//
//  RoleEditSecondViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/11.
//

import UIKit
import MarkhorKit


class RoleEditSecondViewCell: UITableViewCell, Reusable {
    
    var selecteBlock: (() -> ())?
    
    /// 0.11.0.2
    var nodeData: Node? {
        didSet {
            guard let nodeData = nodeData else { return }
            
            let rowS = nodeData.index.split(separator: ".")
            let offSet: CGFloat = 35 + (rowS.count-1).cgFloat * 16.0
            titleLabel.snp.updateConstraints { make in
                make.left.equalTo(offSet)
            }
            contentView.layoutIfNeeded()
            
            expandButton.isHidden = nodeData.state == .none
            refreshArrow()
            
            switch nodeData.selectState {
            case .all:
                selecteButton.setImage(UIImage(named: "square_select_selected"), for: .normal)
            case .none:
                selecteButton.setImage(UIImage(named: "square_select_normal"), for: .normal)
            case .part:
                selecteButton.setImage(UIImage(named: "warehouse_move_addmore"), for: .normal)
            }
            
            guard let model = nodeData.originData as? RoleMenuModel else { return }
            titleLabel.text = model.label
        }
    }
    
    func refreshArrow() {
        guard let nodeData else { return }
        if nodeData.state == .open {
            expandButton.isSelected = true
        } else {
            expandButton.isSelected = false
        }
    }
    
    private lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("展开", for: .normal)
        btn.setTitle("收回", for: .selected)
        btn.setTitleColor(.hex(0x3E7EEC), for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.isUserInteractionEnabled = false
        return btn
    }()
    
    private lazy var selecteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "common_select_normal"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -16, left: -20, bottom: -16, right: -80)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.selecteBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension RoleEditSecondViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.mk.setBottomLine(color: .lineae, left: 8)
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(selecteButton)
        contentView.addSubview(expandButton)
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(16)
            make.left.equalTo(35)
        }
        selecteButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(titleLabel.snp.left).offset(-4)
        }
        expandButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
