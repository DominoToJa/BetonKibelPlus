import UIKit

/// iOS 27+: apki zbudowane nowym Xcode muszą używać cyklu życia UIScene, inaczej padają na starcie.
/// Capacitor 7 ma tylko AppDelegate — ten SceneDelegate tworzy okno z Main.storyboard (CAPBridgeViewController).
class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }
        if window == nil {
            let w = UIWindow(windowScene: windowScene)
            w.rootViewController = UIStoryboard(name: "Main", bundle: nil).instantiateInitialViewController()
            window = w
        }
        window?.makeKeyAndVisible()
        // linki / pliki otwarte przy starcie — przekaż dalej jak w AppDelegate
        for ctx in connectionOptions.urlContexts { _ = UIApplication.shared.delegate?.application?(UIApplication.shared, open: ctx.url, options: [:]) }
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        for ctx in URLContexts { _ = UIApplication.shared.delegate?.application?(UIApplication.shared, open: ctx.url, options: [:]) }
    }
}
