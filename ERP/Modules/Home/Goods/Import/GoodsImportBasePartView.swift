//
//  GoodsImportBasePartView.swift
//  ERP
//
//  Created by wyman on 2025/1/17.
//

import UIKit
import MarkhorKit

class GoodsImportBasePartView: UIView {
    
    var tipTitle: String? {
        didSet {
            guard let tip = tipTitle, tip.count > 0 else {
                tipLabel.attributedText = NSAttributedString()
                return
            }
            let attr1 = NSAttributedString(string: "（", font: .medium(16), textColor: .t18)
            let attr2 = NSAttributedString(string: "*", font: .medium(16), textColor: .tf6)
            let attr3 = NSAttributedString(string: "\(tip)）", font: .medium(16), textColor: .t18)
            tipLabel.attributedText = attr1 + attr2 + attr3
        }
    }
    
    lazy var headerView: UIView = {
        let view = UIView()
        view.mk.setBottomLine(color: .lineae)
        return view
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        return label
    }()
    
    lazy var tipLabel: UILabel = {
        let label = UILabel()
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        baseSetupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension GoodsImportBasePartView {
    func baseSetupUI() {
        backgroundColor = .white
        addSubview(headerView)
        headerView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
        headerView.addSubview(titleLabel)
        headerView.addSubview(tipLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(20)
        }
        tipLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(titleLabel.snp.right)
        }
    }
}
