//
//  SceneDelegate.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit
import VungleAdsSDK
import AppLovinSDK
import AppTrackingTransparency
import GoogleMobileAds
import FirebaseCore

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var window: UIWindow?
    
    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = scene as? UIWindowScene else { return }
        
        window = UIWindow(windowScene: windowScene)
        let vc = TestAddVC()
        window?.rootViewController = vc
        window?.makeKeyAndVisible()
        
        prepareConsent()
    }
    
    private func prepareConsent() {
        ATTrackingManager.requestTrackingAuthorization { status in
            ConsentManager.shared.requestGDPRConsent {
                
                MobileAds.shared.start(completionHandler: nil)
                
                VungleAds.initWithAppId("5e13cc9d61880b27a65bf735") { err in
                    print(err == nil ? "Vungle Initialized ✔" : "Vungle FAILED")
                }
                
                let config = ALSdkInitializationConfiguration(
                    sdkKey: "-gZCVF8CrTwrEnJlmARhvqx70po9HDW0V4Ar-099uam0f3DORup6y9f5_6GvXPy_-Kv7CkquXAGJhPudC-PXeK"
                ) {
                    $0.mediationProvider = ALMediationProviderMAX
                }
                
                ALSdk.shared().initialize(with: config) { _ in
                    RemoteConfigManager.shared.fetch {
                        AdsManager.shared.loadAllAds()
                        NotificationCenter.default.post(name: .sdkReady, object: nil)
                    }
                }
            }
        }
    }
    
    func requestATT() {
        ATTrackingManager.requestTrackingAuthorization { status in
            print("ATT status: \(status.rawValue)")
        }
    }
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        if let root = window?.rootViewController {
            AppOpenManager.shared.showIfAvailable(from: root)
        }
    }
    
    func sceneWillEnterForeground(_ scene: UIScene) {
        AppOpenManager.shared.loadAll()
    }
    
    func sceneWillResignActive(_ scene: UIScene) {
        // App sắp vào background
    }
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        // App đã vào background
    }
}

