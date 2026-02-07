//
//  SceneDelegate.swift
//  niantkachevPW5
//
//  Created by Николай Ткачев on 07/02/2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowScene)
        let nav = UINavigationController(
            rootViewController: NewsAssembly.build()
        )
        window.rootViewController = nav
        self.window = window
        window.makeKeyAndVisible()
    }
}
