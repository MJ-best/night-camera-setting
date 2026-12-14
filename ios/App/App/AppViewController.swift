import UIKit
import Capacitor

class AppViewController: CAPBridgeViewController {
    private var contentOffsetObservation: NSKeyValueObservation?
    private var isResettingHorizontalOffset = false

    override func viewDidLoad() {
        super.viewDidLoad()
        if let scrollView = webView?.scrollView {
            scrollView.bouncesZoom = false
            scrollView.minimumZoomScale = 1.0
            scrollView.maximumZoomScale = 1.0
            scrollView.pinchGestureRecognizer?.isEnabled = false
            scrollView.alwaysBounceHorizontal = false
            scrollView.showsHorizontalScrollIndicator = false

            contentOffsetObservation = scrollView.observe(\.contentOffset, options: [.new]) { [weak self, weak scrollView] _, change in
                guard let self, let scrollView, !self.isResettingHorizontalOffset else { return }
                let offset = change.newValue ?? scrollView.contentOffset
                if abs(offset.x) > 0.1 {
                    self.isResettingHorizontalOffset = true
                    scrollView.setContentOffset(CGPoint(x: 0, y: offset.y), animated: false)
                    self.isResettingHorizontalOffset = false
                }
            }
        }
    }

    override open func capacitorDidLoad() {
        bridge?.registerPluginInstance(CompassPlugin())
    }
}
