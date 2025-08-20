//
//  GoodsSearchView.swift
//  ERP
//
//  Created by wyman on 2025/1/22.
//

import UIKit
import MarkhorKit
import RxRelay

class GoodsSearchView: UIView {
    
    let editingDidEndRelay = PublishRelay<String>()
    let qrcodeScanRley = PublishRelay<Void>()
    
    var isHideenQrButton: Bool = false {
        didSet {
            qrButton.isHidden = isHideenQrButton
            let leftInset: CGFloat = isHideenQrButton ? 12 : 52
            textField.snp.updateConstraints { make in
                make.right.equalTo(-leftInset)
            }
        }
    }

    lazy var qrButton: UIButton = {
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(named: "goods_bar_qr"), for: .normal)
        btn.rx.tap.bind(to: qrcodeScanRley).disposed(by: rx.disposeBag)
        btn.mk.setRightLine(color: .hex(0x979797, alpha: 0.28), top: 8, bottom: 8, right: 8)
        return btn
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.returnKeyType = .search
        view.delegate = self
        view.placeholder = "请输入商品关键词/编号/货编"
        view.keyboardToolbar.doneBarButton.title = "搜索"
        view.clearButtonMode = .whileEditing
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

private extension GoodsSearchView {
    func setupUI() {
        backgroundColor = .mainBackground
        layer.cornerRadius = 6
        
        addSubview(qrButton)
        addSubview(textField)
        qrButton.snp.makeConstraints { make in
            make.top.right.bottom.equalToSuperview()
            make.width.equalTo(52)
        }
        textField.snp.makeConstraints { make in
            make.left.equalTo(12)
            make.top.bottom.equalToSuperview()
            make.right.equalTo(-52)
        }
    }
}



extension GoodsSearchView: UITextFieldDelegate {
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        editingDidEndRelay.accept(textField.text ?? "")
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return false
    }
    
}
