//
//  GoodsListFullFilterViewController.swift
//  ERP
//
//  Created by wyman on 2025/1/15.
//

import UIKit
import MarkhorKit

class GoodsListFullFilterViewController: SheetViewController {
    
    var originFilterBody: GoodsListFilterBody = GoodsListFilterBody()
    var changeFilterComplete: GoodsListFilterChangeComplete?
    var dimissBlock: (() -> ())?
    
    /// 隐藏上下架选择栏
    var isHiddenStatus: Bool = false {
        didSet {
            scrollView.isHiddenStatus = isHiddenStatus
        }
    }
    
    private lazy var scrollView: GoodsListFullFilterContentView = {
        let view = GoodsListFullFilterContentView(originFilterBody: originFilterBody)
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
    static func show(lastBody: GoodsListFilterBody,
                     changeComplete: GoodsListFilterChangeComplete?,
                     dismissBlock: (() -> ())? = nil) -> GoodsListFullFilterViewController {
        let vc = GoodsListFullFilterViewController()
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

private extension GoodsListFullFilterViewController {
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

