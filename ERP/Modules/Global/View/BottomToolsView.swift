//
//  BottomToolsView.swift
//  ERP
//
//  Created by wyman on 2025/1/13.
//

import UIKit
import MarkhorKit
import RxRelay

enum BottomToolsType {
    case singeConfirm
    case doubleConfirm
}

class BottomToolsView: UIView {
    
    let cancleRelay = PublishRelay<Void>()
    let confirmRelay = PublishRelay<Void>()
    
    var cancleTitle: String = "取消" {
        didSet {
            cancleButton.setTitle(cancleTitle, for: .normal)
        }
    }
    
    var confirmTitle: String = "确定" {
        didSet {
            confirmButton.setTitle(confirmTitle, for: .normal)
        }
    }
    
    private var toolsType: BottomToolsType
    
    lazy var cancleButton: ThemeBorderButton = {
        let btn = ThemeBorderButton(type: .custom)
        btn.setTitle("取消", for: .normal)
        btn.rx.tap.bind(to: cancleRelay).disposed(by: rx.disposeBag)
        return btn
    }()
    
    lazy var confirmButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("确定", for: .normal)
        btn.rx.tap.bind(to: confirmRelay).disposed(by: rx.disposeBag)
        return btn
    }()

    init(toolsType: BottomToolsType) {
        self.toolsType = toolsType
        super.init(frame: .zero)
        switch toolsType {
        case .singeConfirm:
            setupSingeConfirmUI()
        case .doubleConfirm:
            setupDoubleConfirmUI()
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

private extension BottomToolsView {
    
    func setupSingeConfirmUI() {
        backgroundColor = .white
        addSubview(confirmButton)
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(16)
            make.height.equalTo(44)
        }
    }

    func setupDoubleConfirmUI() {
        backgroundColor = .white
        addSubview(cancleButton)
        addSubview(confirmButton)
        
        cancleButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.equalTo(12)
            make.height.equalTo(44)
        }
        confirmButton.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.right.equalTo(-12)
            make.height.equalTo(44)
            make.left.equalTo(cancleButton.snp.right).offset(12)
            make.width.equalTo(cancleButton.snp.width)
        }
    }
}
