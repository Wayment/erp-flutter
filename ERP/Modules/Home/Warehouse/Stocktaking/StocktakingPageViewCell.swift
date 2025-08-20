//
//  StocktakingPageViewCell.swift
//  ERP
//
//  Created by wyman on 2025/1/23.
//

import UIKit
import MarkhorKit


class StocktakingPageViewCell: UICollectionViewCell, Reusable {

    var model: StocktakingRecordModel? {
        didSet {
            guard let model else { return }
            nameLabel.text = model.stocktakingWarehouseNames
            
            let attr1 = NSAttributedString(string: "\(model.createBy)", font: .regular(12), textColor: .t11)
            let attr2 = NSAttributedString(string: "在", font: .regular(12), textColor: .ta9)
            let attr3 = NSAttributedString(string: "\(model.createTime)", font: .regular(12), textColor: .t11)
            let attr4 = NSAttributedString(string: "创建", font: .regular(12), textColor: .ta9)
            createLabel.attributedText = attr1+attr2+attr3+attr4
            
            firstAmountIteView.amountLabel.text = "\(model.shouldNum)"
            secondAmountIteView.amountLabel.text = "\(model.actualNum)"
            thirdAmountIteView.amountLabel.text = "\(model.profitNum)"
            fourthAmountIteView.amountLabel.text = "\(model.loseNum)"
        }
    }
    
    lazy var topBackView: UIImageView = {
        let view = UIImageView()
        view.contentMode = .scaleAspectFill
        view.image = UIImage(named: "warehouse_inventory_cell_finished")
        return view
    }()
    
    lazy var bottomBackView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        view.mk.setBottomLine(color: .lineae, bottom: 43)
        return view
    }()
    
    lazy var topIconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "warehouse_inventory_cell_icon"))
        return view
    }()
    lazy var nameLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .t11)
        return label
    }()
    
    lazy var statusButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("已完成", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .medium(14)
        btn.setImage(UIImage(named: "warehouse_inventory_cell_finish"), for: .normal)
        btn.mk.layoutButton(edgeInsetsStyle: .imageLeft, space: 4)
        return btn
    }()
    
    lazy var stackView: UIStackView = {
        let view = UIStackView.HFillStack()
        view.backgroundColor = .tf9
        view.layer.cornerRadius = 8
        return view
    }()
    
    lazy var firstAmountIteView: StocktakingPageAmountItemView = {
        let view = StocktakingPageAmountItemView()
        view.titleLabel.text = "应盘"
        return view
    }()
    lazy var secondAmountIteView: StocktakingPageAmountItemView = {
        let view = StocktakingPageAmountItemView()
        view.titleLabel.text = "实盘"
        return view
    }()
    lazy var thirdAmountIteView: StocktakingPageAmountItemView = {
        let view = StocktakingPageAmountItemView()
        view.titleLabel.text = "盈"
        return view
    }()
    lazy var fourthAmountIteView: StocktakingPageAmountItemView = {
        let view = StocktakingPageAmountItemView()
        view.titleLabel.text = "亏"
        return view
    }()
    lazy var createLabel: UILabel = {
        let label = UILabel(font: .regular(12), textColor: .t11)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}

private extension StocktakingPageViewCell {
    func setupUI() {
        backgroundColor = .clear
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 8
        
        contentView.addSubview(topBackView)
        contentView.addSubview(bottomBackView)
        
        topBackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(51)
        }
        bottomBackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 42, left: 0, bottom: 0, right: 0))
        }
        
        topBackView.addSubview(topIconView)
        topBackView.addSubview(nameLabel)
        topBackView.addSubview(statusButton)
        topIconView.snp.makeConstraints { make in
            make.top.equalTo(13)
            make.left.equalTo(12)
            make.width.height.equalTo(16)
        }
        nameLabel.snp.makeConstraints { make in
            make.centerY.equalTo(topIconView)
            make.left.equalTo(33)
        }
        statusButton.snp.makeConstraints { make in
            make.centerY.equalTo(topIconView)
            make.right.equalTo(-16)
        }
        
        bottomBackView.addSubview(stackView)
        bottomBackView.addSubview(createLabel)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(60)
        }
        createLabel.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.bottom.equalTo(-12)
        }
        
        stackView.addArrangedSubview(firstAmountIteView)
        stackView.addArrangedSubview(secondAmountIteView)
        stackView.addArrangedSubview(thirdAmountIteView)
        stackView.addArrangedSubview(fourthAmountIteView)
    }
}



class StocktakingPageAmountItemView: UIView {
    
    lazy var amountLabel: UILabel = {
        let label = UILabel(font: .semibold(20), textColor: .t11, text: "0")
        return label
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(10), textColor: .t44)
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(amountLabel)
        addSubview(titleLabel)
        
        amountLabel.snp.makeConstraints { make in
            make.top.equalTo(10)
            make.centerX.equalToSuperview()
        }
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(amountLabel.snp.bottom).offset(3)
            make.centerX.equalToSuperview()
        }
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
