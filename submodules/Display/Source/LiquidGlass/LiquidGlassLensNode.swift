import UIKit
import AsyncDisplayKit

public final class LiquidGlassLensNode: ASDisplayNode {

    private let blurView: UIVisualEffectView
    private let highlightLayer = CALayer()
    private let gradientLayer = CAGradientLayer()

    public override init() {
        let effect: UIBlurEffect
        if #available(iOS 13.0, *) {
            effect = UIBlurEffect(style: .systemUltraThinMaterial)
        } else {
            effect = UIBlurEffect(style: .light)
        }

        self.blurView = UIVisualEffectView(effect: effect)
        super.init()

        self.setViewBlock { self.blurView }
        self.clipsToBounds = false
    }

    public override func didLoad() {
        super.didLoad()

        blurView.clipsToBounds = true

        gradientLayer.colors = [
            UIColor.white.withAlphaComponent(0.18).cgColor,
            UIColor.white.withAlphaComponent(0.04).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)

        blurView.layer.addSublayer(gradientLayer)

        highlightLayer.backgroundColor = UIColor.white.withAlphaComponent(0.25).cgColor
        highlightLayer.opacity = 0.0
        blurView.layer.addSublayer(highlightLayer)

        self.layer.shadowOpacity = 0.35
        self.layer.shadowRadius = 18
        self.layer.shadowOffset = CGSize(width: 0, height: 10)
        self.layer.shadowColor = UIColor.black.cgColor
    }

    public override func layout() {
        super.layout()
        blurView.frame = self.bounds
        gradientLayer.frame = blurView.bounds
        highlightLayer.frame = blurView.bounds

        let radius = min(bounds.width, bounds.height) / 2
        blurView.layer.cornerRadius = radius
        self.layer.cornerRadius = radius
        self.layer.shadowPath = UIBezierPath(
            roundedRect: bounds,
            cornerRadius: radius
        ).cgPath
    }

    // MARK: Animations

    public func setPressed(_ pressed: Bool) {
        let scale: CGFloat = pressed ? 0.92 : 1.0
        let opacity: Float = pressed ? 1.0 : 0.0

        UIView.animate(
            withDuration: pressed ? 0.12 : 0.45,
            delay: 0,
            usingSpringWithDamping: pressed ? 1.0 : 0.55,
            initialSpringVelocity: 0.6,
            options: [.allowUserInteraction],
            animations: {
                self.transform = CATransform3DMakeScale(scale, scale, 1)
                self.highlightLayer.opacity = opacity
            }
        )
    }

    public func setStretch(_ value: CGFloat, vertical: Bool) {
        let v = max(-1, min(1, value))
        let s: CGFloat = 0.08

        let sx = vertical ? (1 - abs(v) * s) : (1 + abs(v) * s)
        let sy = vertical ? (1 + abs(v) * s) : (1 - abs(v) * s)

        self.transform = CATransform3DMakeScale(sx, sy, 1)
    }
}
