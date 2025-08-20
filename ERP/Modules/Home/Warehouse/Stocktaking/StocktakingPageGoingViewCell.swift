//
//  StocktakingPageGoingViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/24.
//

import Foundation


class StocktakingPageGoingViewCell: StocktakingPageViewCell {
    
    var endBlock: (() -> ())?
    
    private lazy var endButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("结束盘点", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .medium(12)
        btn.backgroundColor = .hex(0xF4F8FB)
        btn.layer.cornerRadius = 14
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.endBlock?()
        }).disposed(by: rx.disposeBag)
        btn.isHidden = !UserManager.shared.permission.stocktaking.edit
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        topBackView.image = UIImage(named: "warehouse_inventory_cell_going")
        topIconView.image = UIImage(named: "warehouse_inventory_cell_icon_going")
        
        statusButton.setTitle("进行中", for: .normal)
        statusButton.setImage(UIImage(named: "warehouse_inventory_cell_status_going"), for: .normal)
        statusButton.setTitleColor(.white, for: .normal)
        
        nameLabel.textColor = .white

        stackView.backgroundColor = .hex(0xF3F8FF)
        
        firstAmountIteView.amountLabel.textColor = .theme
        firstAmountIteView.titleLabel.textColor = .hex(0x3E7EEC, alpha: 0.5)
        
        secondAmountIteView.amountLabel.textColor = .theme
        secondAmountIteView.titleLabel.textColor = .hex(0x3E7EEC, alpha: 0.5)
        
        thirdAmountIteView.amountLabel.textColor = .theme
        thirdAmountIteView.titleLabel.textColor = .hex(0x3E7EEC, alpha: 0.5)
        
        fourthAmountIteView.amountLabel.textColor = .theme
        fourthAmountIteView.titleLabel.textColor = .hex(0x3E7EEC, alpha: 0.5)
        
        bottomBackView.addSubview(endButton)
        endButton.snp.makeConstraints { make in
            make.centerY.equalTo(createLabel)
            make.right.equalTo(-12)
            make.size.equalTo(CGSize(width: 87, height: 28))
        }
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
}
