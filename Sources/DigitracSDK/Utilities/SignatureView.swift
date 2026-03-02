//
//  SignatureView.swift
//  DigitracSDK
//
//  Created by Harsh Kumawat on 11/02/26.
//

import UIKit

class SignatureView: UIView {

    private var path = UIBezierPath()
    private var previousPoint: CGPoint?
    
    var strokeColor: UIColor = .black
    var lineWidth: CGFloat = 2.0
    
    // Clear signature
    func clear() {
        path.removeAllPoints()
        setNeedsDisplay()
    }
    
    // Get image of signature
    func getSignatureImage() -> UIImage? {
        guard !path.isEmpty else { return nil }
        UIGraphicsBeginImageContextWithOptions(bounds.size, false, 0)
        defer { UIGraphicsEndImageContext() }
        strokeColor.setStroke()
        path.stroke()
        let image = UIGraphicsGetImageFromCurrentImageContext()
        return image
    }
    
    // MARK: - Touch handling
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let point = touches.first?.location(in: self) else { return }
        previousPoint = point
        path.move(to: point)
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let point = touches.first?.location(in: self), let prev = previousPoint else { return }
        path.addLine(to: point)
        previousPoint = point
        setNeedsDisplay()
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        previousPoint = nil
    }
    
    override func draw(_ rect: CGRect) {
        strokeColor.setStroke()
        path.lineWidth = lineWidth
        path.stroke()
    }
}
