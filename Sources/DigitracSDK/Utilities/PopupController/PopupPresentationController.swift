//
//  PopupPresentationController.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 17/02/26.
//

import UIKit

final class PopupPresentationController: UIPresentationController {

    private let blurView = UIVisualEffectView(effect: UIBlurEffect(style: .dark))

    override var frameOfPresentedViewInContainerView: CGRect {
        guard let container = containerView else { return .zero }

        let containerBounds = container.bounds
        
        // Width 85% of screen
        let width = containerBounds.width * 0.85
        
        // Dynamic height from VC
        let height = presentedViewController.preferredContentSize.height
        
        let originX = (containerBounds.width - width) / 2
        let originY = (containerBounds.height - height) / 2
        
        return CGRect(x: originX, y: originY, width: width, height: height)
    }

    override func presentationTransitionWillBegin() {
        guard let container = containerView else { return }

        blurView.frame = container.bounds
        blurView.alpha = 0
        container.addSubview(blurView)

        presentedViewController.view.layer.cornerRadius = 16
        presentedViewController.view.clipsToBounds = true

        presentedViewController.transitionCoordinator?.animate(alongsideTransition: { _ in
            self.blurView.alpha = 1
        })
    }

    override func dismissalTransitionWillBegin() {
        presentedViewController.transitionCoordinator?.animate(alongsideTransition: { _ in
            self.blurView.alpha = 0
        })
    }
}
