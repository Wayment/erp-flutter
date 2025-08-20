//
//  CustomPresentationController.swift
//  MarkhorKit
//
//  Created by Wyman on 2024/4/1.
//

import UIKit

public class CustomPresentationController: UIPresentationController {
    private lazy var blackView: UIView = {
        let view: UIView = UIView()
        view.backgroundColor = UIColor.black
        if let frame = self.containerView?.bounds {
            view.frame = frame
        }
        return view
    }()

    public override init(presentedViewController: UIViewController, presenting presentingViewController: UIViewController?) {
        super.init(presentedViewController: presentedViewController, presenting: presentingViewController)

        presentedViewController.modalPresentationStyle = .custom
    }

    public override func presentationTransitionWillBegin() {
        super.presentationTransitionWillBegin()

        containerView?.addSubview(blackView)

        let transitionCoordinator: UIViewControllerTransitionCoordinator? = presentingViewController.transitionCoordinator

        blackView.alpha = 0

        transitionCoordinator?.animate(alongsideTransition: { (_: UIViewControllerTransitionCoordinatorContext) in

            self.blackView.alpha = 0.4
        })
    }

    public override func dismissalTransitionWillBegin() {
        super.dismissalTransitionWillBegin()

        let transitionCoordinator: UIViewControllerTransitionCoordinator? = presentingViewController.transitionCoordinator
        transitionCoordinator?.animate(alongsideTransition: { _ in

            self.blackView.alpha = 0
        })
    }

    public override func presentationTransitionDidEnd(_ completed: Bool) {
        super.presentationTransitionDidEnd(completed)

        if !completed { blackView.removeFromSuperview() }
    }

    public override func dismissalTransitionDidEnd(_ completed: Bool) {
        super.dismissalTransitionDidEnd(completed)

        if completed { blackView.removeFromSuperview() }
    }

    public override var frameOfPresentedViewInContainerView: CGRect {
        guard let containerViewBounds: CGRect = self.containerView?.bounds else { return UIScreen.main.bounds }

        let presentedViewContentSize: CGSize = size(forChildContentContainer: presentedViewController, withParentContainerSize: containerViewBounds.size)
        var presentedViewControllerFrame: CGRect = containerViewBounds
        presentedViewControllerFrame.size.height = presentedViewContentSize.height
        presentedViewControllerFrame.origin.y = containerViewBounds.maxY - presentedViewContentSize.height
        return presentedViewControllerFrame
    }

    public override func preferredContentSizeDidChange(forChildContentContainer container: UIContentContainer) {
        super.preferredContentSizeDidChange(forChildContentContainer: container)

        if container.isEqual(presentedViewController) { containerView?.setNeedsLayout() }
    }

    public override func containerViewWillLayoutSubviews() {
        super.containerViewWillLayoutSubviews()

        if let frame: CGRect = self.containerView?.bounds { blackView.frame = frame }
    }
}

// MARK: - UIViewControllerTransitioningDelegate

extension CustomPresentationController: UIViewControllerTransitioningDelegate {
    public func presentationController(forPresented presented: UIViewController, presenting: UIViewController?, source: UIViewController) -> UIPresentationController? {
        return self
    }
}
