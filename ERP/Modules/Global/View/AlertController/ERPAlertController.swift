//
//  ERPAlertController.swift
//  ERP
//
//  Created by wyman on 2025/4/8.
//

import UIKit
import MarkhorKit

extension ERPAlertController {
    public enum Style: Int {
        case actionSheet
        case alert
    }
}

extension ERPAlertController {
    ///  定制通用确定提示框
    static func showConfirm(title: String? = nil,
                            message: String? = nil,
                            cancleText: String = "取消",
                            confirmText: String = "确定",
                            cancleHandler: ((ERPAlertAction) -> Void)? = nil,
                            confirmHandler: ((ERPAlertAction) -> Void)? = nil) {
        
        let cancleAction = ERPAlertAction(title: cancleText, style: .default, handler: cancleHandler)
        let confirmAction = ERPAlertAction(title: confirmText, style: .theme, handler: confirmHandler)
        let alertVC = ERPAlertController(title: title, message: message, preferredStyle: .alert)
        alertVC.addAction(cancleAction)
        alertVC.addAction(confirmAction)
        alertVC.customPresent(animated: true)
    }
    
    ///  定制通用选择框
    static func showOptionsSheet(title: String? = nil,
                                optionList: [String],
                                selectIndexHandler: @escaping ((_ index: Int) -> ())) {
        let alertVC = ERPAlertController(title: title, message: nil, preferredStyle: .actionSheet, isHadCancle: true)
        for (index, option) in optionList.enumerated() {
            let action = ERPAlertAction(title: option, style: .default) { _ in
                selectIndexHandler(index)
            }
            alertVC.addAction(action)
        }
        alertVC.customPresent(animated: true)
    }
}

class ERPAlertController: MarkhorKit.BaseViewController {

    init(title: String?, message: String?, preferredStyle: Style, isHadCancle: Bool = false) {
        self.alertTitle = title
        self.message = message
        self.preferredStyle = preferredStyle
        if preferredStyle == .actionSheet && isHadCancle {
            let cancleAction = ERPAlertAction(title: "取消", style: .theme)
            actions.append(cancleAction)
        }
        super.init(nibName: nil, bundle: nil)
    }
    private var alertTitle: String?
    private var message: String?
    
    private var preferredStyle: Style
    
    private var alertWidth: CGFloat = ScreenHelper.minLength - 64
    private var sheetButtonHeight: CGFloat = 52
    private var maxSheetButtonListHeihgt: CGFloat = ScreenHelper.maxLength * 0.6
    
    /// 是否持续锁死
    var isLockWindow: Bool = false

    var isEmptyTitle: Bool {
        return alertTitle?.isEmpty ?? true
    }

    var isEmptyMessage: Bool {
        return message?.isEmpty ?? true
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    lazy var contentView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 8
        view.layer.masksToBounds = true
        return view
    }()

    lazy var titleLabel: UILabel = {
        let label = UILabel(frame: CGRect.zero)
        label.font = UIFont.medium(16)
        label.textColor = UIColor.hex(0x181818)
        label.text = alertTitle
        label.textAlignment = .center
        return label
    }()
    
    lazy var messageLabel: UILabel = {
        let label = UILabel(frame: CGRect.zero)
        label.font = .regular(14)
        label.textColor = UIColor.hex(0x111111)
        label.numberOfLines = 0
        label.text = message
        label.textAlignment = .center
        return label
    }()
    
    func addAction(_ action: ERPAlertAction) {
        self.actions.append(action)
    }
    
    var actions: [ERPAlertAction] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .hex(0x000000, alpha: 0.5)
        setupUI()
    }
    
    func customPresent(animated: Bool, completion: (() -> Void)? = nil) {
        if preferredStyle == .actionSheet {
            mk.present(contentView: contentView, dierction: .bottom, completion: completion)
        } else {
            mk.present(contentView: contentView, dierction: .center, completion:  completion)
        }
    
    }
    
    func customDismiss(animated: Bool, completion: (() -> Void)? = nil) {
        guard !isLockWindow else {
            completion?()
            return
        }
        if preferredStyle == .actionSheet {
            mk.dismiss(contentView: contentView, dierction: .bottom, completion: completion)
        } else {
            mk.dismiss(contentView: contentView, dierction: .center, completion: completion)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        guard preferredStyle == .actionSheet else { return }
        guard let firstTouch = touches.first else { return }
        let point = firstTouch.location(in: view)
        if !contentView.frame.contains(point) {
            customDismiss(animated: true)
        }
    }

}

extension ERPAlertController {
    func setupUI() {
        if preferredStyle == .alert {
            setupAlertUI()
        } else {
            setupSheetUI()
        }
            
    }
    
    func setupAlertUI() {
        view.addSubview(contentView)
        contentView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(alertWidth)
        }
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(messageLabel)

        let textInset: CGFloat = 16
        if !isEmptyTitle {
            titleLabel.snp.makeConstraints { (make) in
                make.top.equalTo(16)
                make.left.right.equalToSuperview().inset(textInset)
            }
            
            if !isEmptyMessage {
                messageLabel.snp.makeConstraints { (make) in
                    make.top.equalTo(titleLabel.snp.bottom).offset(28)
                    make.left.right.equalToSuperview().inset(textInset)
                }
            } else {
                titleLabel.snp.updateConstraints { make in
                    make.top.equalTo(36)
                }
                messageLabel.snp.makeConstraints { (make) in
                    make.top.equalTo(titleLabel.snp.bottom).offset(0)
                    make.left.right.equalToSuperview().inset(textInset)
                }
            }
        } else {
            messageLabel.snp.makeConstraints { (make) in
                make.top.equalTo(30)
                make.left.right.equalToSuperview().inset(textInset)
            }
        }
        
        let btnArr = actions.map({ buildAlertButton(action: $0) })
        
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = 10
        contentView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.equalTo(messageLabel.snp.bottom).offset(46)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(42)
            make.bottom.equalTo(-20)
        }
        btnArr.forEach({ stackView.addArrangedSubview($0) })
    }
    
    func setupSheetUI() {
        view.addSubview(contentView)
        contentView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        contentView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
        }
        
        let topView = UIView()
        contentView.addSubview(topView)
        topView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(64)
        }

        if let _title = alertTitle, !_title.isEmpty {
            topView.addSubview(titleLabel)
            titleLabel.snp.makeConstraints { (make) in
                make.top.equalTo(20)
                make.left.right.equalToSuperview().inset(32)
            }
            topView.mk.setBottomLine(color: .hex(0xF5F5F5), height: 0.5)
            
            let closeBtn = UIButton(type: .custom)
            closeBtn.setTitle("关闭", for: .normal)
            closeBtn.setTitleColor(.t18, for: .normal)
            closeBtn.titleLabel?.font = .regular(14)
            closeBtn.rx.tap.subscribe(onNext: {[weak self] (_) in
                self?.customDismiss(animated: true)
            }).disposed(by: rx.disposeBag)
            topView.addSubview(closeBtn)
            closeBtn.snp.makeConstraints { make in
                make.centerY.equalTo(titleLabel)
                make.right.equalTo(0)
                make.size.equalTo(CGSize(width: 60, height: 44))
            }
        }
        
        let midScrollView = UIScrollView()
        midScrollView.isScrollEnabled = false
        contentView.addSubview(midScrollView)
        
        let defaultActions = actions.filter({ $0.style == .default })
        let cancleAction = actions.filter({ $0.style == .theme }).first
        let defaultBtnArr = defaultActions.map({ buildSheetButton(action: $0) })

        let contentHeight = sheetButtonHeight * defaultBtnArr.count.cgFloat
        var satcktScrollHeihgt = contentHeight
        if satcktScrollHeihgt > maxSheetButtonListHeihgt{
            satcktScrollHeihgt = maxSheetButtonListHeihgt
            midScrollView.isScrollEnabled = true
        }
        let topMargin: CGFloat = isEmptyTitle ? 0 : 65
        midScrollView.snp.makeConstraints { make in
            make.top.equalTo(topMargin)
            make.left.right.equalToSuperview()
            make.height.equalTo(satcktScrollHeihgt)
            make.bottom.equalTo(-ScreenHelper.safeBottomMargin-12)
        }
        midScrollView.contentSize = CGSize(width: ScreenHelper.minLength, height: contentHeight)
        
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = 0.0
        midScrollView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.left.equalToSuperview()
            make.width.equalTo(ScreenHelper.minLength)
            make.height.equalTo(contentHeight)
        }
        defaultBtnArr.forEach( {stackView.addArrangedSubview($0)} )
        
        guard let _cancleAction = cancleAction else { return }
        
        let bottomHeight: CGFloat = ScreenHelper.safeBottomMargin+68
        midScrollView.snp.updateConstraints { make in
            make.bottom.equalTo(-bottomHeight)
        }
        
        
        let bottomView = UIView()
        contentView.addSubview(bottomView)
        bottomView.snp.makeConstraints { make in
            make.left.bottom.right.equalToSuperview()
            make.height.equalTo(bottomHeight)
        }

        let cancleButton = ThemeBorderButton()
        cancleButton.titleLabel?.font = .medium(16)
        cancleButton.setTitle(_cancleAction.title, for: .normal)
        bottomView.addSubview(cancleButton)
        cancleButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
        cancleButton.rx.tap.subscribe(onNext: {[weak self, weak _cancleAction] _ in
            guard let wAction = _cancleAction else { return }
            self?.customDismiss(animated: true, completion: {
                wAction.handler?(wAction)
            })
        }).disposed(by: rx.disposeBag)
        
    }

    func buildAlertButton(action: ERPAlertAction) -> UIButton {
        let btn = UIButton(type: .custom)
        btn.setTitle(action.title, for: .normal)
        btn.layer.cornerRadius = 42 * 0.5
        btn.layer.masksToBounds = true
        btn.titleLabel?.font = UIFont.medium(14)
        
        if action.style == .default {
            btn.setTitleColor(.hex(0x111111), for: .normal)
            btn.setBackgroundImage(UIImage(color: .hex(0xF9F9F9)), for: .normal)
        } else {
            btn.setTitleColor(.hex(0xFFFFFF), for: .normal)
            btn.setBackgroundImage(UIImage(color: .theme), for: .normal)
        }
        btn.rx.tap.subscribe(onNext: {[weak self, weak action] _ in
            guard let wAction = action else { return }
            self?.customDismiss(animated: true, completion: {
                wAction.handler?(wAction)
            })
        }).disposed(by: rx.disposeBag)
        
        return btn
    }
    
    func buildSheetButton(action: ERPAlertAction) -> UIButton {
        let btn = UIButton(type: .custom)
        if let _attrtiTitle = action.attributedTitle {
            btn.setAttributedTitle(_attrtiTitle, for: .normal)
        } else {
            btn.setTitle(action.title, for: .normal)
            btn.titleLabel?.font = UIFont.regular(14)
            btn.setTitleColor(.hex(0x111111), for: .normal)
        }
        btn.mk.setBottomLine(color: .hex(0xF5F5F5), height: 0.5, left: 12, right: 12)
        
        btn.rx.tap.subscribe(onNext: {[weak self, weak action] _ in
            guard let wAction = action else { return }
            self?.customDismiss(animated: true, completion: {
                wAction.handler?(wAction)
            })
        }).disposed(by: rx.disposeBag)
        
        return btn
    }
    
}
