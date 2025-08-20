//
//  SceneManager.swift
//  ERP
//
//  Created by wyman on 2025/1/7.
//

import UIKit
import MarkhorKit

public class SceneManager {
    
    @discardableResult
    static func webPage(_ urlString: String) -> WebViewController? {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return nil }
        let webVC = WebViewController()
        webVC.loadUrlString(urlString)
        currentNavVC.pushViewController(webVC, animated: true)
        return webVC
    }
    
    static func qrCodeScanGoods(isKeep: Bool = false, complete: @escaping ScanGoodsDidComplete) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = ERPQRCodeScannerController()
        vc.isKeep = isKeep
        vc.scanGoodsDidComplete = complete
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 回到首页的tab
    static func tabbarHomeType(_ type: TabBarType) {
        guard let tabVC = UIApplication.mk.delegateRootViewController() as? MainTabBarController else {
            return
        }
        tabVC.changeIndexHome(type)
    }
    
    /// 打印商品
    static func printGoods(_ model: GoodsModel) {
        PrintTicketViewController.printGoods(model.erpProductId)
    }
    
    /// 打印订单
    static func printOrder(_ order: OrderModel) {
        PrintReceiptViewController.print(order)
    }
    
    /// 系统设置页
    static func openAppSettings() {
        guard let openSettingsURL = UIApplication.openSettingsURLString.toUrl else { return }
        UIApplication.shared.open(openSettingsURL)
    }
    
    static func userAgreementPage() {
        let vc = SceneManager.webPage(APPKeyConfig.userAgreementLink)
        vc?.title = "用户协议"
    }
    
    static func userPrivacyPage() {
        let vc = SceneManager.webPage(APPKeyConfig.userPrivacyLink)
        vc?.title = "隐私协议"
    }

}

/// 业务
extension SceneManager {
    
    static func goodsDetail(_ goodsId: Int) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = GoodsDetailViewController(goodsId: goodsId)
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    static func bookDetail(_ bookId: Int) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = GoodsBookDetailViewController(reservationId: bookId)
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    static func orderDetail(_ orderId: Int) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = OrderDetailViewController(orderId: orderId)
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    static func exprotGoods(_ model: GoodsModel? = nil,
                            salesType: OrderSalesType? = nil,
                            reserveModel: ReservationModel? = nil,
                            orderModel: OrderModel? = nil) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = GoodsExportCreateViewController()
        vc.defaultGoods = model
        vc.defaultSalesType = salesType
        vc.reserveModel = reserveModel
        vc.orderModel = orderModel
        currentNavVC.pushViewController(vc, animated: true)
    }
}

extension SceneManager {
 
    /// 单选商品
    static func singleChoiceGoods(defaultId: Int?, isOnlyOn: Bool = false, complete: @escaping SingleChoiceGoodsCompletion) {
        guard let currentNavVC = UIViewController.mk.current() else { return }
        let vc = GoodsSelectViewController()
        vc.isMulti = false
        vc.singleChoiceGoodsCompletion = complete
        if isOnlyOn {
            vc.filetrBody.localIsOnlyOn = true
        }
        if let defaultId {
            vc.selectedGoodsIds = [defaultId]
        }
        let navic = UINavigationController(rootViewController: vc)
        navic.modalPresentationStyle = .fullScreen
        currentNavVC.present(navic, animated: true)
    }
    
    /// 多选商品
    static func multiChoiceGoods(defaultIds: [Int]?,
                                 isOnlyOn: Bool = false,
                                 limitPageSize: Int? = nil,
                                 complete: @escaping MultiChoiceGoodsCompletion) {
        guard let currentNavVC = UIViewController.mk.current() else { return }
        let vc = GoodsSelectViewController()
        vc.isMulti = true
        vc.multiChoiceGoodsCompletion = complete
        if isOnlyOn {
            vc.filetrBody.localIsOnlyOn = true
        }
        if let limitPageSize {
            vc.filetrBody.localLimitPageSize = limitPageSize
        }
//        if let defaultIds {
//            vc.selectedGoodsIds = Set(defaultIds)
//        }
        let navic = UINavigationController(rootViewController: vc)
        navic.modalPresentationStyle = .fullScreen
        currentNavVC.present(navic, animated: true)
    }
    
    /// 单选员工
    static func singleChoiceStaff(_ type: PersonSelectType, defaultUser: UserInfoModel?, complete: @escaping SingleChoiceStaffCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = PersonSelectViewController(listType: type, isMulti: false)
        vc.singleChoiceStaffBlock = complete
        if let defaultUser {
            vc.selectedIdSet = [defaultUser.userId]
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 多选员工
    static func multiChoiceStaff(_ type: PersonSelectType, defaultUsers: [UserInfoModel]?, complete: @escaping MultiChoiceStaffCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = PersonSelectViewController(listType: type, isMulti: true)
        vc.multiChoiceStaffBlock = complete
        if let defaultUsers {
            vc.selectedIdSet = Set(defaultUsers.map({ $0.userId }))
            vc.historySelectedList = defaultUsers
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 单选仓库
    static func singleChoiceWarehouse(_ complete: @escaping SingleChoiceWarehouseCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = WarehouseSelectViewController()
        vc.singleChoiceWarehouseBlock = complete
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 单选品牌
    static func singleChoiceBrand(defaultId: Int?, complete: @escaping SingleChoiceBrandCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = BrandSelectViewController()
        vc.isMulti = false
        vc.singleChoiceBrandBlock = complete
        if let defaultId {
            vc.selectedIdSet = [defaultId]
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 多选品牌
    static func multiChoiceBrand(defaultIds: [Int]?, complete: @escaping MultiChoiceBrandCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = BrandSelectViewController()
        vc.isMulti = true
        vc.mulitChoiceBrandBlock = complete
        if let defaultIds {
            vc.selectedIdSet = Set(defaultIds)
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 单选分类
    static func singleChoiceCategory(defaultId: Int?, complete: @escaping SingleChoiceCategoryCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = CategorySelectViewController()
        vc.singleChoiceCategoryBlock = complete
        if let defaultId {
            vc.selectedIdSet = [defaultId]
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
    
    /// 多选分类
    static func multiChoiceCategory(defaultIds: [Int]?, complete: @escaping MultiChoiceCategoryCompletion) {
        guard let currentNavVC = UIViewController.mk.currentNavigation() else { return }
        let vc = CategorySelectViewController()
        vc.isMulti = true
        vc.multiChoiceCategoryBlock = complete
        if let defaultIds {
            vc.selectedIdSet = Set(defaultIds)
        }
        currentNavVC.pushViewController(vc, animated: true)
    }
}
