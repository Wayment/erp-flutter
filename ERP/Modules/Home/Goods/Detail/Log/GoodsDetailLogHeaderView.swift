//
//  GoodsDetailLogHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/1/16.
//

import UIKit
import MarkhorKit

class GoodsDetailLogHeaderView: UIView {
    
    private lazy var timeButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("操作时间", for: .normal)
        btn.setImage(UIImage(named: "list_option_rank_normal"), for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.layoutButton(edgeInsetsStyle: .imageRight, space: 3)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
        }).disposed(by: rx.disposeBag)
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

private extension GoodsDetailLogHeaderView {
    func setupUI() {
        backgroundColor = .white
        addSubview(timeButton)
        timeButton.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}
