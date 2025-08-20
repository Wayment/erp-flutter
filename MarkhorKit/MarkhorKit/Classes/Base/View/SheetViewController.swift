//
//  SheetViewController.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/3/29.
//

import UIKit
import RxCocoa
import NSObject_Rx

open class SheetViewController: BaseViewController {
    
    public var contentHeight: CGFloat = ScreenHelper.maxLength * 0.5
    
    public var isEnableTouchOutSizeDismiss: Bool = true
    
    /// 是否modal方式展示
    public var isModal: Bool = false
    
    public lazy var contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .hex(0xFFFFFF)
        return view
    }()
    
    private var dierction: PresentDierction = .bottom

    open override func viewDidLoad() {
        super.viewDidLoad()
        sheetSetupUI()
    }

    open override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        guard isEnableTouchOutSizeDismiss else { return }
        guard let firstTouch = touches.first else { return }
        let point = firstTouch.location(in: view)
        if !contentView.frame.contains(point) {
            customDismiss()
        }
    }
    
    @objc open func customDismiss(completion: (() -> Void)? = nil) {
        view.endEditing(true)
        /// 不同方式对应不同的miss
        if self.isModal {
            mk.dismiss(contentView: contentView, dierction: dierction, completion: completion)
        } else {
            mk.hide(contentView: contentView, dierction: dierction, completion: completion)
        }
    }
    
    @objc open func customBottomPresent() {
        customPresent(direction: .bottom)
    }
    
    open func customPresent(direction: PresentDierction = .bottom) {
        self.dierction = direction
        self.isModal = true
        mk.present(contentView: contentView, dierction: dierction)
    }
    
    @objc open func customBottomShow() {
        customShow(direction: .bottom)
    }
    
    open func customShow(direction: PresentDierction = .bottom) {
        self.dierction = direction
        self.isModal = false
        mk.show(contentView: contentView, dierction: dierction)
    }
}

private extension SheetViewController {
    func sheetSetupUI() {

        view.backgroundColor = .hex(0x000000, alpha: 0.6)
        view.addSubview(contentView)
        contentView.frame = CGRect(x: 0, y: ScreenHelper.maxLength-contentHeight, width: ScreenHelper.minLength, height: contentHeight)
    }
    
}
