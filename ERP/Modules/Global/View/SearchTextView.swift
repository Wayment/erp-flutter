//
//  SearchTextView.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit
import RxRelay
import IQKeyboardManager

class SearchTextView: UIView {
    
    let editingDidEndRelay = PublishRelay<String>()
    let didBeginEditingRelay = PublishRelay<Void>()

    var placeholder: String? {
        didSet {
            textField.placeholder = placeholder
        }
    }
    
    var searchText: String? {
        return textField.text
    }
    
    lazy var backView: UIView = {
        let view = UIView()
        view.backgroundColor = .mainBackground
        view.layer.cornerRadius = 6
        return view
    }()
    
    private lazy var iconView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "home_search_icon"))
        view.contentMode = .center
        return view
    }()
    
    lazy var textField: UITextField = {
        let view = UITextField()
        view.font = .regular(14)
        view.textColor = .t11
        view.returnKeyType = .search
        view.delegate = self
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

private extension SearchTextView {
    func setupUI() {
        backgroundColor = .white
        addSubview(backView)
        backView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 4, left: 16, bottom: 4, right: 16))
        }
        
        backView.addSubview(textField)
        backView.addSubview(iconView)
        textField.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 0, left: 36, bottom: 0, right: 0))
        }
        iconView.snp.makeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.width.equalTo(36)
        }
    }
}

extension SearchTextView: UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        didBeginEditingRelay.accept(Void())
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        editingDidEndRelay.accept(textField.text ?? "")
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return false
    }
  
}
