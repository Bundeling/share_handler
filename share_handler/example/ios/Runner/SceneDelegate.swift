import Flutter
import UIKit
import share_handler_ios

// Subclasses Flutter's built-in scene delegate (Flutter 3.35+). FlutterSceneDelegate already
// handles window setup, plugin registration, and forwards scene(_:openURLContexts:) and
// scene(_:continue:) back to plugins via their UIApplicationDelegate methods - which the
// share handler plugin already implements. The only gap is the cold-start case: when iOS
// delivers the shared URL inside UIScene.ConnectionOptions on scene(_:willConnectTo:options:),
// FlutterSceneDelegate does not replay that through application(_:open:options:). Forward it
// here so getInitialSharedMedia() sees the payload.
class SceneDelegate: FlutterSceneDelegate {
    override func scene(_ scene: UIScene,
                        willConnectTo session: UISceneSession,
                        options connectionOptions: UIScene.ConnectionOptions) {
        super.scene(scene, willConnectTo: session, options: connectionOptions)
        ShareHandlerIosPlatform.instance.sceneWillConnect(options: connectionOptions)
    }
}
