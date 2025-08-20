//
//  PrintTicketTopView.swift
//  ERP
//
//  Created by wyman on 2025/5/9.
//

import UIKit
import MarkhorKit

class PrintTicketTopView: UIView {
    
    var printCount: Int {
        return countItemView.count
    }
    
    var printerItem: WifiPrinterInfo? {
        didSet {
            choiceItemView.printerTitle = printerItem?.modelName
        }
    }
    
    private lazy var backView: GradientView = {
        let view = GradientView()
        view.gradientCcolors = [.hex(0xE8F7FD), .hex(0xE7EEFC)]
        view.layer.masksToBounds = true
        view.layer.cornerRadius = 6
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.hex(0xFFFFFF).cgColor
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var choiceItemView: PrintTicketTopChoiceView = {
        let view = PrintTicketTopChoiceView()
        view.choiceButton.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.handleSelectPrinter()
        }).disposed(by: rx.disposeBag)
        return view
    }()
    
    private lazy var countItemView: PrintTicketTopCountView = {
        let view = PrintTicketTopCountView()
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

private extension PrintTicketTopView {
    func setupUI() {
        addSubview(backView)
        backView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(88)
        }
        backView.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 8, left: 0, bottom: 8, right: 0))
        }
        
        stackView.addArrangedSubview(choiceItemView)
        stackView.addArrangedSubview(countItemView)
    }
    
    func handleSelectPrinter() {
        PrinterListViewController.selectList { printer in
            self.printerItem = printer.toWifiInfo()
        }
    }
}


fileprivate class PrintTicketTopChoiceView: UIView {
    
    var printerTitle: String? {
        didSet {
            if let printerTitle {
                choiceButton.setTitle(printerTitle, for: .normal)
            } else {
                choiceButton.setTitle("请选择打印机 >", for: .normal)
            }
        }
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .hex(0x111111, alpha: 0.5), text: "打印机")
        return label
    }()
    
    lazy var choiceButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setTitle("请选择打印机 >", for: .normal)
        btn.setTitleColor(.t11, for: .normal)
        btn.titleLabel?.font = .regular(14)
        btn.mk.hitTestEdgeInsets = UIEdgeInsets(top: -8, left: 0, bottom: -8, right: 0)
        return btn
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        addSubview(choiceButton)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        choiceButton.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
        }
    }
}

fileprivate class PrintTicketTopCountView: UIView {
    
    var count: Int {
        return amountView.count
    }
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel(font: .regular(14), textColor: .hex(0x111111, alpha: 0.5), text: "打印数量")
        return label
    }()
    
    private lazy var amountView: RoundAmountOperationView = {
        let view = RoundAmountOperationView()
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(12)
        }
        
        addSubview(amountView)
        amountView.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.right.equalTo(-12)
            make.size.equalTo(CGSize(width: 76, height: 24))
        }
    }
}
