//
//  PrintSettingTicketViewCell.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit


class PrintSettingTicketViewCell: UICollectionViewCell, Reusable {
    
    var editBlock: (() -> ())?

    var model: PrintTicketModel? {
        didSet {
            guard let model else { return }
            nameLabel.text = model.erpPrintName
            detailLabel.text = model.erpCategoryNames
            ticketView.isHiddenTitle = model.isHiddenTitle
            ticketView.fullItemList = model.configList
            ticketView.title = model.title
            
            ticketContentView.customLayoutScrollView()
        }
    }
    
    private lazy var nameLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    private lazy var detailLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .hex(0x111111, alpha: 0.5))
        label.numberOfLines = 0
        return label
    }()
    
    private lazy var editButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("编辑", for: .normal)
        btn.setTitleColor(.theme, for: .normal)
        btn.titleLabel?.font = .regular(12)
        btn.setImage(UIImage(named: "print_ticker_edit"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.editBlock?()
        }).disposed(by: rx.disposeBag)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: -8, bottom: -8, right: -8)
        btn.isHidden = !UserManager.shared.permission.print.tagEdit
        return btn
    }()
    
    private lazy var topBackView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xF2FFFB)
        view.layer.cornerRadius = 6
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.white.cgColor
        return view
    }()
    
    private lazy var ticketContentView: AutoLayoutScrollView = {
        let view = AutoLayoutScrollView(frame: CGRect(x: 0, y: 0, width: 170, height: ScreenHelper.minLength))
        return view
    }()
    
    private lazy var ticketView: PrintSettingTicketPreviewView = {
        let view = PrintSettingTicketPreviewView()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension PrintSettingTicketViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.layer.cornerRadius = 6
        
        contentView.addSubview(ticketContentView)
        ticketContentView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        ticketContentView.containView.addSubview(topBackView)
        ticketContentView.containView.addSubview(nameLabel)
        ticketContentView.containView.addSubview(editButton)
        ticketContentView.containView.addSubview(detailLabel)
        ticketContentView.containView.addSubview(ticketView)

        topBackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.bottom.equalTo(detailLabel.snp.bottom).offset(24)
        }

        nameLabel.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
        }
        editButton.snp.makeConstraints { make in
            make.centerY.equalTo(nameLabel)
            make.right.equalTo(-12)
        }
        detailLabel.snp.makeConstraints { make in
            make.top.equalTo(35)
            make.left.right.equalToSuperview().inset(12)
        }
        ticketView.snp.makeConstraints { make in
            make.top.equalTo(detailLabel.snp.bottom).offset(9)
            make.left.right.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        ticketContentView.customLayoutScrollView()
    }
}
