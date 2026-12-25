// VPort — minimal host shell. The engine is a static library built by scripts/build.sh.
import UIKit
import Metal

@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ app: UIApplication,
                     didFinishLaunchingWithOptions opts: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        guard let device = MTLCreateSystemDefaultDevice() else {
            fatalError("VPort needs a Metal-capable device")
        }
        NSLog("VPort: Metal device %@, %.1f GB recommended budget",
              device.name, Double(device.recommendedMaxWorkingSetSize) / 1_073_741_824)

        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = GameViewController(device: device)
        window.makeKeyAndVisible()
        self.window = window
        return true
    }
}

final class GameViewController: UIViewController {
    private let device: MTLDevice
    private var engine: UnsafeMutableRawPointer?

    init(device: MTLDevice) {
        self.device = device
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func loadView() {
        let view = MTKView(frame: UIScreen.main.bounds, device: device)
        view.colorPixelFormat = .bgra8Unorm
        view.preferredFramesPerSecond = 60
        view.isMultipleTouchEnabled = true
        self.view = view
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        FileManager.default.createDirectory(at: docs.appendingPathComponent("mods"),
                                            withIntermediateDirectories: true)
        // engine = vport_engine_start(device, Bundle.main.resourcePath, docs.path)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        // if let engine { vport_engine_pause(engine) }
    }
}
