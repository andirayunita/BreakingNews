//
//  SceneDelegate.swift
//  BreakingNews
//
//  Created by Andira Yunita on 15/12/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        let initialViewController = ArticleListSceneWireframe().viewController
        initialViewController.view.backgroundColor = .blue
        initialViewController.title = "Breaking News"
        
        let navigationController = UINavigationController(rootViewController: initialViewController)
        let window = UIWindow(windowScene: windowScene)
        window.rootViewController = navigationController
        self.window = window
        window.makeKeyAndVisible()
    }
}

