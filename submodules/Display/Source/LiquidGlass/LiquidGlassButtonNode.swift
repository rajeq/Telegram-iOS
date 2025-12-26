import UIKit
import AsyncDisplayKit
import Display

public final class LiquidGlassButtonNode: ASControlNode {

    private let glassNode: LiquidGlassLensNode
    private let iconNode: ASImageNode

    public override init() {
        self.glassNode = LiquidGlassLensNode()
        self.iconNode = ASImageNode()

        super.init()

        self.automaticallyManagesSubnodes = true

        self.iconNode.contentMode = .scaleAspectFit
        self.iconNode.isUserInteractionEnabled = false

        self.addSubnode(self.glassNode)
        self.addSubnode(self.iconNode)
    }

    public func setImage(_ image: UIImage?) {
        self.iconNode.image = image
    }



    public override var isHighlighted: Bool {
        didSet {
            self.glassNode.setPressed(isHighlighted)
        }
    }



    public func setStretch(_ value: CGFloat) {
        self.glassNode.setStretch(value, vertical: true)
    }


    public override func layout() {
        super.layout()

        self.glassNode.frame = self.bounds
        self.iconNode.frame = self.bounds.insetBy(dx: 10.0, dy: 10.0)
    }
}
