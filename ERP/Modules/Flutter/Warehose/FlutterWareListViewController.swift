//
//  FlutterWareListViewController.swift
//  ERP
//
//  Created by wyman on 2025/8/16.
//

import UIKit
import MarkhorKit
import FlutterPluginRegistrant

class FlutterWareListViewController: BaseViewController {
    
    private lazy var flutterVC: FlutterViewController = {
        let view = FlutterViewController(project: nil, initialRoute: "/ware", nibName: nil, bundle: nil)
        return view
    }()
    
    private lazy var testButton: ThemeFillButton = {
        let btn = ThemeFillButton(type: .custom)
        btn.setTitle("调用flutter", for: .normal)
        btn.rx.tap.subscribe(onNext: {[weak self] (_) in
            self?.callFlutter()
        }).disposed(by: rx.disposeBag)
        return btn
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
    }

}

private extension FlutterWareListViewController {
    func setupUI() {
        addChild(flutterVC)
        view.addSubview(flutterVC.view)
        flutterVC.view.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.bottom.right.equalTo(0)
        }
        
        let channel = FlutterMethodChannel(name: "com.example/native", binaryMessenger: flutterVC.binaryMessenger)
        channel.setMethodCallHandler { call, result in
            if call.method == "getNativeData" {
                // 回调 Flutter
                result("这是 iOS 原生返回的数据")
            }else if call.method == "normalNotifi" {
                print("收到了flutter的通知")
            } else {
                result(FlutterMethodNotImplemented)
            }
        }
        
        view.addSubview(testButton)
        testButton.snp.makeConstraints { make in
            make.top.equalTo(ScreenHelper.navigationBarMaxY)
            make.left.equalTo(0)
            make.width.equalTo(CGSize(width: 120, height: 48))
        }

    }
    
    func callFlutter() {
        let channel = FlutterMethodChannel(name: "com.example/native", binaryMessenger: flutterVC.binaryMessenger)
        channel.invokeMethod("showMessage", arguments: "这是iOS参数") { result in
            print("showMessage call back")
            if let reply = result as? String {
                print("Flutter 返回的结果: \(reply)")
            }
        }
    }

    func setupBind() {
    
    }
}
