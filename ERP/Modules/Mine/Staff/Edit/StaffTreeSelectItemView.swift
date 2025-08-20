//
//  StaffTreeSelectItemView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class StaffTreeSelectItemView: UIView {
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "row_expand_normal"), for: .normal)
        btn.setImage(UIImage(named: "row_expand_selected"), for: .selected)
        btn.isUserInteractionEnabled = false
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

private extension StaffTreeSelectItemView {
    func setupUI() {
        addSubview(titleLabel)
        addSubview(expandButton)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(36)
        }
        expandButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
    }
}


class StaffTreeSelectViewCell: UITableViewCell, Reusable {
    
    var node: Node? {
        didSet {
            guard let node = node else { return }
            guard let model = node.originData as? DeptTreeModel else { return }
            titleLabel.text = model.label
            expandButton.isHidden = model.children.count == 0
            expandButton.isSelected = node.state == .open
            let indexTuples = node.index.components(separatedBy: ".")
            let rightMargin: CGFloat = indexTuples.count.cgFloat * 16
            expandButton.snp.updateConstraints { make in
                make.left.equalTo(rightMargin)
            }
            contentView.layoutIfNeeded()
        }
    }
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    lazy var expandButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "row_expand_normal"), for: .normal)
        btn.setImage(UIImage(named: "row_expand_selected"), for: .selected)
        btn.isUserInteractionEnabled = false
        return btn
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        selectionStyle = .none
        
        contentView.addSubview(expandButton)
        contentView.addSubview(titleLabel)
        expandButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
            make.size.equalTo(CGSize(width: 15, height: 15))
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(expandButton.snp.right).offset(6)
        }

    }
}
