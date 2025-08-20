//
//  MiddlePlugViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/14.
//

import UIKit
import MarkhorKit

class MiddlePlugViewController: UIViewController {
    
    var contentTopInset: CGFloat = ScreenHelper.navigationBarMaxY
    var contentHeight: CGFloat = 200

    
    lazy var contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        return view
    }()
    
    lazy var backView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0x000000, alpha: 0.5)
        view.layer.masksToBounds = true
        return view
    }()
    

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .clear
        view.addSubview(backView)
        backView.snp.makeConstraints { make in
            make.top.equalTo(contentTopInset)
            make.left.bottom.right.equalToSuperview()
        }
        
        backView.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.top.equalTo(0)
            make.left.right.equalToSuperview()
            make.height.equalTo(contentHeight)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        guard let firstTouch = touches.first else { return }
        let point = firstTouch.location(in: view)
        let contentFrame =  contentView.convert(contentView.frame, to: view)
        if !contentFrame.contains(point) {
            customHide()
        }
    }

    func customShow() {
        guard let currentVC = UIViewController.mk.current() else { return }
        self.view.frame = currentVC.view.bounds
        currentVC.addChild(self)
        currentVC.view.addSubview(self.view)
        contentView.snp.updateConstraints { make in
            make.top.equalTo(-self.contentHeight)
        }
        self.view.layoutIfNeeded()
        backView.backgroundColor = .hex(0x000000, alpha: 0.0)
        UIView.animate(withDuration: 0.25) {
            self.contentView.snp.updateConstraints { make in
                make.top.equalTo(0)
            }
            self.backView.backgroundColor = .hex(0x000000, alpha: 0.5)
            self.view.layoutIfNeeded()
        }
    }
    
    func customHide() {
        UIView.animate(withDuration: 0.25) {
            self.backView.backgroundColor = .hex(0x000000, alpha: 0.0)
            self.contentView.snp.updateConstraints { make in
                make.top.equalTo(-self.contentHeight)
            }
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.view.removeFromSuperview()
            self.removeFromParent()
        }
    }
}

