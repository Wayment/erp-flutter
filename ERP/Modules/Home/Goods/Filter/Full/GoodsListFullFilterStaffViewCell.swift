//
//  GoodsListFullFilterStaffViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import Foundation
import UIKit
import MarkhorKit

class GoodsListFullFilterStaffViewCell: GoodsListFullFilterBaseViewCell {
    
    var selectedStaffList: [UserInfoModel] = [] {
        didSet {
            if selectedStaffList.count > 0 {
                let showText = selectedStaffList.map({ $0.nickName }).joined(separator: ",")
                holderButton.isHidden = true
                valueView.isHidden = false
                valueView.text = showText
            } else {
                holderButton.isHidden = false
                valueView.isHidden = true
            }
        }
    }
    
    var isJustSingle: Bool = false
    
    private lazy var holderButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("选择\(filterType.name)", for: .normal)
        btn.setTitleColor(.ta9, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "filter_more_arrow"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 4)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectStaff()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var valueView: GoodsListFullFilterStaffValueView = {
        let view = GoodsListFullFilterStaffValueView()
        view.clickValueBlock = {[weak self] in
            self?.handleSelectStaff()
        }
        view.clearBlock = {[weak self] in
            self?.clearSelected()
        }
        return view
    }()
    
    override init(filterType: GoodsListFullFilterType) {
        super.init(filterType: filterType)
        setupUI()
    }
    
    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func clearSelected() {
        super.clearSelected()
        selectedStaffList = []
    }

}

private extension GoodsListFullFilterStaffViewCell {
    func setupUI() {
        backgroundColor = .clear
        mk.setConstraintSize(CGSize(width: 300, height: 40))

        addSubview(holderButton)
        addSubview(valueView)
        holderButton.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.right.equalTo(-12)
        }
        valueView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
            make.height.equalTo(25)
        }
    }

    func handleSelectStaff() {
        var selectType: PersonSelectType?
        switch filterType {
        case .promoter:
            selectType = .promoter
        case .recycler:
            selectType = .recycler
        case .customer:
            selectType = .customer
        case .saler:
            selectType = .saler
        case .importer:
            selectType = .importer
        default:
            break
        }
        guard let selectType else { return }
        
        let users = selectedStaffList
        if isJustSingle {
            SceneManager.singleChoiceStaff(selectType, defaultUser: users.first) { staff in
                self.selectedStaffList = [staff]
            }
        } else {
            SceneManager.multiChoiceStaff(selectType, defaultUsers: users) {[weak self] staffList in
                self?.selectedStaffList = staffList
            }
        }
    }
}

fileprivate class GoodsListFullFilterStaffValueView: UIView {
    
    var clearBlock: (() -> ())?
    var clickValueBlock: (() -> ())?
    
    var text: String? {
        didSet {
            valueLabel.text = text
        }
    }
    
    private lazy var valueLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t44)
        label.textAlignment = .right
        return label
    }()
    
    private lazy var deleteButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "filter_time_clear"), for: .normal)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -6, left: -6, bottom: -6, right: -6)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.clearBlock?()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        layer.cornerRadius = 4
        backgroundColor = .hex(0xF9F9F9)
        
        addSubview(deleteButton)
        addSubview(valueLabel)
        
        deleteButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-6)
        }
        valueLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-28)
            make.left.equalTo(14)
            make.width.lessThanOrEqualTo(160)
        }
        mk.addTapGesture {[weak self] _ in
            self?.clickValueBlock?()
        }
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

}

