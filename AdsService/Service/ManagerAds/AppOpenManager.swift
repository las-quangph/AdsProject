//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit

class AppOpenManager {

    static let shared = AppOpenManager()
    
    func loadAll() {
        AdMobAppOpen.shared.load()
        AppLovinInterstitial.shared.load()
        VungleAppOpen.shared.load()
    }

    func showIfAvailable(from vc: UIViewController) {
        tryShow(priority: AdPriority.interOrder, index: 0, from: vc)
    }
    
    private func tryShow(priority: [AdSDK], index: Int, from vc: UIViewController) {
        
        if index >= priority.count { return }
        
        switch priority[index] {
            
        case .admob:
            if AdMobAppOpen.shared.isReady {
                AdMobAppOpen.shared.show(from: vc)
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
            
        case .applovin:
            if AppLovinInterstitial.shared.isReady {
                AppLovinInterstitial.shared.show()
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
            
        case .vungle:
            if VungleAppOpen.shared.isReady {
                VungleAppOpen.shared.showIfAvailable(from: vc)
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
        }
    }
}
