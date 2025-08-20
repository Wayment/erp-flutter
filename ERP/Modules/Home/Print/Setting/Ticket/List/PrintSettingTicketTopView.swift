//
//  PrintSettingTicketTopView.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit

class PrintSettingTicketTopView: UIView {
    
    var count: Int = 0 {
        didSet {
            countLabel.text = "\(count)个模板"
        }
    }
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "print_ticker_title_icon"))
        return view
    }()
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .white, text: "打印模版管理")
        return label
    }()
    
    private lazy var countLabel: UILabel = {
        let label = UILabel(font: .medium(14), textColor: .white, text: "0个模板")
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension PrintSettingTicketTopView {
    func setupUI() {
        layer.contents = UIImage(named: "warehouse_inventory_cell_going")?.cgImage
        
        addSubview(iconView)
        addSubview(titleLabel)
        addSubview(countLabel)
        
        iconView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(32)
        }
        countLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-16)
        }
    }
}
