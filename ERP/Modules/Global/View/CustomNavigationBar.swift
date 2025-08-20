//
//  CustomNavigationBar.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit

class CustomNavigationBar: UIView {
    
    lazy var contentView: UIView = {
        let view = UIView()
        return view
    }()
    
    lazy var backButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "navigation_bar_back_black"), for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            UIViewController.mk.currentNavigation()?.popViewController(animated: true)
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .t00
        label.font = .medium(18)
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        customSetupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }

}

private extension CustomNavigationBar {
    func customSetupUI() {
        backgroundColor = .white
        addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(ScreenHelper.navigationBarHeight)
        }
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(backButton)
        titleLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        backButton.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.width.equalTo(44)
        }
    }
}
