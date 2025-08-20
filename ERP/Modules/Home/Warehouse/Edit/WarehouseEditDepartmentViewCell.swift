//
//  WarehouseEditDepartmentViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit


class WarehouseEditDepartmentViewCell: UITableViewCell, Reusable {
    
    var selectRowBlock: ((_ isSelcted: Bool) -> ())?

    var model: DeptTreeModel? {
        didSet {
            guard let model else { return }
            firstLabel.text = model.label
            secondLabel.text = model.parentLabel ?? "-"
            thirdLabel.text = model.leader ?? "-"
        }
    }
    
    var isCustomSelected: Bool = false {
        didSet {
            selectButton.isSelected = isCustomSelected
        }
    }
    
    private lazy var selectButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "square_select_normal"), for: .normal)
        btn.setImage(UIImage(named: "square_select_selected"), for: .selected)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            guard let self = self else { return }
            self.selectButton.isSelected = !self.selectButton.isSelected
            self.selectRowBlock?(self.selectButton.isSelected)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var firstLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        label.textAlignment = .center
        label.mk.setLeftLine(color: .white)
        return label
    }()
    private lazy var secondLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        label.mk.setLeftLine(color: .white)
        label.textAlignment = .center
        return label
    }()
    private lazy var thirdLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .t18)
        label.mk.setLeftLine(color: .white)
        label.textAlignment = .center
        return label
    }()

    private lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        return view
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

}

private extension WarehouseEditDepartmentViewCell {
    func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        contentView.mk.setTopLine(color: .white)
        
        contentView.addSubview(stackView)
        contentView.addSubview(selectButton)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 36, bottom: 0, right: 0))
        }
        selectButton.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.width.equalTo(36)
        }
        stackView.addArrangedSubview(firstLabel)
        stackView.addArrangedSubview(secondLabel)
        stackView.addArrangedSubview(thirdLabel)
    }
}
