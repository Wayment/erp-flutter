//
//  FlutterOrderListViewController.swift
//  ERP
//
//  Created by wyman on 2025/8/16.
//

import UIKit
import MarkhorKit
import FlutterPluginRegistrant

class FlutterOrderListViewController: BaseViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension FlutterOrderListViewController {
    func setupUI() {
        let flutterVC = FlutterViewController(project: nil, initialRoute: "/order", nibName: nil, bundle: nil)
        addChild(flutterVC)
        view.addSubview(flutterVC.view)
        flutterVC.view.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.bottom.right.equalTo(0)
        }
    }

    func setupBind() {
    
    }
}
