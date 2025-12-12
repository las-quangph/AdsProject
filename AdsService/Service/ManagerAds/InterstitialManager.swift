//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit
import GoogleMobileAds

class InterstitialManager {

    static let shared = InterstitialManager()
    var lastShownSDK: AdSDK?

    func load() {
        AdMobInterstitial.shared.load()
        AppLovinInterstitial.shared.load()
        VungleInterstitialService.shared.load()
    }

    func show(from vc: UIViewController) {
        lastShownSDK = nil   // reset
        tryShow(priority: AdPriority.interOrder, index: 0, from: vc)
    }
    
    private func tryShow(priority: [AdSDK], index: Int, from vc: UIViewController) {
        
        if index >= priority.count {
            return
        }
        
        switch priority[index] {
            
        case .admob:
            if let ad = AdMobInterstitial.shared.ad {
                lastShownSDK = .admob
                ad.present(from: vc)
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
            
        case .applovin:
            if AppLovinInterstitial.shared.isReady {
                lastShownSDK = .applovin
                AppLovinInterstitial.shared.show()
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
            
        case .vungle:
            if VungleInterstitialService.shared.isReady {
                lastShownSDK = .vungle
                VungleInterstitialService.shared.show(from: vc)
            } else {
                tryShow(priority: priority, index: index+1, from: vc)
            }
        }
    }
}
