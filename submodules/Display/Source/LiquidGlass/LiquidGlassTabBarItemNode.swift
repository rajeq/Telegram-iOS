import AsyncDisplayKit
import UIKit

public final class LiquidGlassTabBarItemNode: ASDisplayNode {

    private let lens = LiquidGlassLensNode()
    private let iconNode = ASImageNode()
    private let titleNode = ImmediateTextNode()

    public var selected: Bool = false {
        didSet {
            iconNode.alpha = selected ? 1.0 : 0.7
            titleNode.alpha = selected ? 1.0 : 0.6
        }
    }

    public override init() {
        super.init()
        automaticallyManagesSubnodes = true
    }

    public func configure(icon: UIImage?, title: NSAttributedString) {
        iconNode.image = icon
        titleNode.attributedText = title
    }

    public func setHighlighted(_ h: Bool) {
        lens.setPressed(h)
    }

    public func setStretch(_ v: CGFloat) {
        lens.setStretch(v, vertical: false)
    }

    public override func layoutSpecThatFits(_ size: ASSizeRange) -> ASLayoutSpec {
        iconNode.style.preferredSize = CGSize(width: 22, height: 22)

        let stack = ASStackLayoutSpec.vertical()
        stack.spacing = 2
        stack.alignItems = .center
        stack.children = [iconNode, titleNode]

        let inset = ASInsetLayoutSpec(
            insets: UIEdgeInsets(top: 6, left: 6, bottom: 6, right: 6),
            child: stack
        )

        return ASOverlayLayoutSpec(child: lens, overlay: inset)
    }

    public override func layout() {
        super.layout()
        lens.frame = bounds
    }
}
