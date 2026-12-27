import UIKit



/// A class inheriting UIViewController to detect resource leaks.
public final class CountedViewController: UIViewController {
    /// Number of living CountedViewController.
    public private(set) static var numberOfLiving: UInt = 0


    public init() {
        CountedViewController.numberOfLiving += 1
        super.init(nibName: nil, bundle: nil)
    }


    public required init?(coder aDecoder: NSCoder) {
        return nil
    }


    deinit {
        // NOTE: UIKit releases its objects on the main thread.
        MainActor.assumeIsolated {
            CountedViewController.numberOfLiving -= 1
        }
    }
}