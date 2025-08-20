//
//  OrderListFullFilterViewController.swift
//  ERP
//
//  Created by wyman on 2025/4/12.
//

import UIKit
import MarkhorKit

typealias OrderListFilterChangeComplete = ((_ changeBody: OrderListFilterBody) -> ())

class OrderListFullFilterViewController: SheetViewController {
    
    var originFilterBody: OrderListFilterBody = OrderListFilterBody()
    var changeFilterComplete: OrderListFilterChangeComplete?
    var dimissBlock: (() -> ())?
    
    private lazy var scrollView: OrderListFullFilterContentView = {
        let view = OrderListFullFilterContentView(originFilterBody: originFilterBody)
        return view
    }()

    private lazy var resetButton: ThemeGrayFillButton = {
        let btn = ThemeGrayFillButton(type: .custom)
        btn.setTitle("重置", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleReset()
        }).disposed(by: rx.disposeBag)
        return btn
    }()
    
    private lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleConfirm()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }
    
    @discardableResult
    static func show(lastBody: OrderListFilterBody,
                     changeComplete: OrderListFilterChangeComplete?,
                     dismissBlock: (() -> ())? = nil) -> OrderListFullFilterViewController {
        let vc = OrderListFullFilterViewController()
        vc.originFilterBody = lastBody
        vc.changeFilterComplete = changeComplete
        vc.customShow(direction: .right)
        vc.dimissBlock = dismissBlock
        return vc
    }

    override func customDismiss(completion: (() -> Void)? = nil) {
        super.customDismiss(completion: dimissBlock)
    }
    
}

private extension OrderListFullFilterViewController {
    func setupUI() {
        contentView.snp.makeConstraints { make in
            make.top.bottom.right.equalToSuperview()
            make.width.equalTo(300)
        }
        contentView.addSubview(scrollView)
        contentView.addSubview(resetButton)
        contentView.addSubview(confirmButton)
        scrollView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 0, bottom: 70+ScreenHelper.safeBottomMargin, right: 0))
        }
        
        resetButton.snp.makeConstraints { make in
            make.bottom.equalTo(-16-ScreenHelper.safeBottomMargin)
            make.left.equalTo(12)
            make.height.equalTo(38)
        }
        confirmButton.snp.makeConstraints { make in
            make.bottom.equalTo(resetButton.snp.bottom)
            make.right.equalTo(-12)
            make.height.equalTo(38)
            make.left.equalTo(resetButton.snp.right).offset(12)
            make.width.equalTo(resetButton.snp.width)
        }
    }

    func setupBind() {
    
    }
    
    func handleReset() {
        scrollView.resetFilter()
    }
    
    func handleConfirm() {
        let body = scrollView.getFilterBody()
        changeFilterComplete?(body)
        customDismiss()
    }
}

