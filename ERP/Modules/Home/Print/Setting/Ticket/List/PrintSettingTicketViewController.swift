//
//  PrintSettingTicketViewController.swift
//  ERP
//
//  Created by wyman on 2025/3/22.
//

import UIKit
import MarkhorKit
import JXPagingView

class PrintSettingTicketViewController: BaseViewController {
    
    private var listViewDidScrollCallback: ((UIScrollView) -> ())?
    
    private var dataList: [PrintTicketModel] = []
    
    private lazy var topView: PrintSettingTicketTopView = {
        let view = PrintSettingTicketTopView()
        return view
    }()
    
    private lazy var collectionView: UICollectionView = {
        let flowLayout = UICollectionViewFlowLayout()
        flowLayout.scrollDirection = .horizontal
        flowLayout.itemSize = CGSize(width: 56, height: 56)
        flowLayout.minimumLineSpacing = 12
        flowLayout.minimumInteritemSpacing = 12
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
        collectionView.backgroundColor = UIColor.clear
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.showsVerticalScrollIndicator = false
        collectionView.rd.register(reusableCell: PrintSettingTicketViewCell.self)
        
        collectionView.contentInset = UIEdgeInsets(top: 0, left: 12, bottom: 0, right: 12)
        
        return collectionView
    }()
    
    private lazy var bottomView: BottomToolsView = {
        let view = BottomToolsView(toolsType: .singeConfirm)
        view.confirmTitle = "新建打印模版"
        view.isHidden = true
        return view
    }()


    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBind()
        loadData()
        
        if UserManager.shared.permission.print.tagAdd {
            bottomView.isHidden = false
            bottomView.snp.updateConstraints { make in
                make.bottom.equalTo(0)
            }
        }
    }

}

private extension PrintSettingTicketViewController {
    
    func setupUI() {
        view.addSubview(topView)
        view.addSubview(collectionView)
        view.addSubview(bottomView)
        topView.snp.makeConstraints { make in
            make.top.equalTo(12)
            make.left.right.equalToSuperview().inset(12)
            make.height.equalTo(44)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(68)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(bottomView.snp.top).offset(-20)
        }
        bottomView.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.bottom.equalTo(ScreenHelper.safeBottomMargin+68)
            make.height.equalTo(ScreenHelper.safeBottomMargin+68)
        }
    }

    func setupBind() {
        bottomView.confirmRelay.subscribe(onNext: {[weak self] in
            self?.handleTicketCreate()
        }).disposed(by: rx.disposeBag)
    }
    
    func loadData() {
        APIPrint.tickerList().subscribe {[weak self] list in
            self?.dataList = list
            self?.topView.count = list.count
            self?.collectionView.reloadData()
        } onFailure: { err in
            ToastManager.showText(err.toastText)
        }.disposed(by: rx.disposeBag)
    }
    
    func handleTicketCreate() {
        let vc = PrintTicketEditViewController()
        vc.changeTicketBlock = {[weak self] in
            self?.loadData()
        }
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func handleTicketEdit(_ model: PrintTicketModel) {
        let vc = PrintTicketEditViewController()
        vc.ticketId = model.erpPrintTagId
        vc.changeTicketBlock = {[weak self] in
            self?.loadData()
        }
        navigationController?.pushViewController(vc, animated: true)
    }
}

extension PrintSettingTicketViewController: UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell: PrintSettingTicketViewCell = collectionView.rd.dequeueReusableCell(for: indexPath)
        let model = dataList[indexPath.item]
        cell.model = model
        cell.editBlock = {[weak self] in
            self?.handleTicketEdit(model)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 170, height: collectionView.frame.height)
    }
}

extension PrintSettingTicketViewController: JXPagingViewListViewDelegate, UIScrollViewDelegate {
    func listView() -> UIView {
        return view
    }
    
    func listScrollView() -> UIScrollView {
        return collectionView
    }
    
    func listViewDidScrollCallback(callback: @escaping (UIScrollView) -> ()) {
        listViewDidScrollCallback = callback
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        listViewDidScrollCallback?(scrollView)
    }
}
