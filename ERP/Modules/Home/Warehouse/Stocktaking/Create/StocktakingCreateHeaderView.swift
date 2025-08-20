//
//  StocktakingCreateHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/2/19.
//

import UIKit
import MarkhorKit
import RxRelay

class StocktakingCreateHeaderView: UIView {
    
    let searchRelay = PublishRelay<String>()
    
    var isLock: Bool {
        return switchButton.isOn
    }

    private lazy var searchView: StocktakingSearchView = {
        let view = StocktakingSearchView()
        view.editingDidEndRelay.bind(to: searchRelay).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var tipLabel: UILabel = {
        let label = UILabel()
        let attr1 = NSAttributedString(string: "库存锁定", font: .medium(16), textColor: .t18)
        let attr2 = NSAttributedString(string: "(开启后盘点期间库存数量保持不变)", font: .regular(12), textColor: .ta9)
        label.attributedText = attr1 + attr2
        return label
    }()
    
    private lazy var switchButton: UISwitch = {
        let view = UISwitch()
        return view
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension StocktakingCreateHeaderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(searchView)
        addSubview(tipLabel)
        addSubview(switchButton)
        tipLabel.snp.makeConstraints { make in
            make.bottom.equalTo(-12)
            make.left.equalTo(20)
        }
        switchButton.snp.makeConstraints { make in
            make.centerY.equalTo(tipLabel)
            make.right.equalTo(-12)
        }
        searchView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(44)
        }
    }
}
