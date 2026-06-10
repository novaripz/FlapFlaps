import SpriteKit

class ShopScene: SKScene {

    override func didMove(to view: SKView) {

        backgroundColor = .black

        let label = SKLabelNode(fontNamed: "Avenir-Heavy")

        label.text = "SHOP"

        label.fontSize = 60

        label.position = CGPoint(
            x: frame.midX,
            y: frame.midY
        )

        addChild(label)
    }
}
