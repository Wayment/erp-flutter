//
//  RoleEditHeaderView.swift
//  ERP
//
//  Created by wyman on 2025/2/4.
//

import UIKit
import MarkhorKit

class RoleEditHeaderView: UIView {
    
    var updateHeightBlock: ((_ height: CGFloat) -> ())?
    
    var roleGrandModel: UserRoleGrandModel? {
        didSet {
            guard let roleGrandModel else { return }
            nameItemView.textField.text = roleGrandModel.data.roleName
            remarkItemView.textField.text = roleGrandModel.data.remark
            dataView.roldeModel = roleGrandModel.data
        }
    }
    
    lazy var nameItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "角色名称"
        view.textField.placeholder = "请填写名称"
        return view
    }()
    
    lazy var remarkItemView: GoodsImportItemTextView = {
        let view = GoodsImportItemTextView()
        view.titleLabel.text = "角色备注"
        view.textField.placeholder = "请填写备注"
        return view
    }()
    
    private lazy var stackView: UIStackView = {
        let view = UIStackView.VFillStack()
        return view
    }()
    
    private lazy var dataView: RoleEditDataConfigView = {
        let view = RoleEditDataConfigView()
        view.updateHeightBlock = {[weak self] height in
            self?.handleUpdateConfigHeight(height)
        }
        return view
    }()
    
    private lazy var menuBottomView: UIView = {
        let view = UIView()
        view.backgroundColor = .mainBackground
        view.addSubview(menuLabel)
        menuLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.left.equalTo(16)
        }
        return view
    }()
    
    private lazy var menuLabel: UILabel = {
        let label = UILabel(font: .medium(16), textColor: .t18)
        label.text = "菜单权限配置"
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    /// 构建数据权限面板
    func updateHeader(salesList: [CommonDictModel], priceList: [CommonDictModel], goodsList: [CommonDictModel]) {
        dataView.updateHeader(salesList: salesList, priceList: priceList, goodsList: goodsList)
    }
    
    func getConfigData() -> RoleBody? {
        guard let name = nameItemView.textField.text, !name.isEmpty else {
            ToastManager.showText(nameItemView.textField.placeholder!)
            return nil
        }
        var body = dataView.getConfigData()
        body?.roleName = name
        body?.remark = remarkItemView.textField.text
        return body
    }

}

private extension RoleEditHeaderView {
    func setupUI() {
        backgroundColor = .white
        
        addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(52*2)
        }
        stackView.addArrangedSubview(nameItemView)
        stackView.addArrangedSubview(remarkItemView)
        
        addSubview(dataView)
        addSubview(menuBottomView)
        dataView.snp.makeConstraints { make in
            make.top.equalTo(stackView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(menuBottomView.snp.top)
        }
        menuBottomView.snp.makeConstraints { make in
            make.height.equalTo(52)
            make.left.bottom.right.equalToSuperview()
        }
    }
    
    func handleUpdateConfigHeight(_ dataHeight: CGFloat) {
        updateHeightBlock?(52*2+dataHeight+52)
    }
}
