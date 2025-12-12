//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import UIKit

class BannerManager {
    
    static let shared = BannerManager()
    private init() {}
    
    func loadBanner(into container: UIView, rootVC: UIViewController) {
        if !RemoteConfigManager.shared.bannerEnabled {
            container.isHidden = true
            return
        }

        tryLoadBanner(priority: AdPriority.bannerOrder, index: 0, container: container, rootVC: rootVC)
    }
    
    private func tryLoadBanner(priority: [AdSDK], index: Int,
                               container: UIView, rootVC: UIViewController) {
        
        if index >= priority.count {
            container.isHidden = true
            return
        }
        
        switch priority[index] {
            
        case .admob:
            AdMobBannerService.attachBanner(to: rootVC, container: container)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                if container.subviews.isEmpty {
                    self.tryLoadBanner(priority: priority, index: index + 1,
                                       container: container, rootVC: rootVC)
                }
            }
            
        case .applovin:
            AppLovinBanner.attachBanner(into: container)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                if container.subviews.isEmpty {
                    self.tryLoadBanner(priority: priority, index: index + 1,
                                       container: container, rootVC: rootVC)
                }
            }
            
        case .vungle:
            VungleBanner.shared.load(into: container)
        }
    }
}
