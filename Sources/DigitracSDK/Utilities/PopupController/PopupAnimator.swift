//
//  PopupAnimator.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 17/02/26.
//

import UIKit

final class PopupAnimator: NSObject, UIViewControllerAnimatedTransitioning {

    let isPresenting: Bool

    init(isPresenting: Bool) {
        self.isPresenting = isPresenting
    }

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return 0.35
    }

    func animateTransition(using transitionContext: UIViewControllerContextTransitioning) {
        
        let container = transitionContext.containerView
        
        if isPresenting {
            guard let toView = transitionContext.view(forKey: .to) else { return }
            
            container.addSubview(toView)
            
            let finalFrame = transitionContext.finalFrame(for: transitionContext.viewController(forKey: .to)!)
            
            toView.frame = finalFrame.offsetBy(dx: 0, dy: container.frame.height)
            
            UIView.animate(withDuration: 0.35, animations: {
                toView.frame = finalFrame
            }) { finished in
                transitionContext.completeTransition(finished)
            }
            
        } else {
            guard let fromView = transitionContext.view(forKey: .from) else { return }
            
            UIView.animate(withDuration: 0.35, animations: {
                fromView.frame = fromView.frame.offsetBy(dx: 0, dy: container.frame.height)
            }) { finished in
                transitionContext.completeTransition(finished)
            }
        }
    }
}
