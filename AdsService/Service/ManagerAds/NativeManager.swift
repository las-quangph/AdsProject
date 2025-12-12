//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import ObjectiveC
import VungleAdsSDK
import AppLovinSDK
import GoogleMobileAds

class NativeManager: NSObject {
    
    static let shared = NativeManager()
    
    private weak var lastVC: UIViewController?
    
    var admobAd: NativeAd?
    var applovinView: MANativeAdView?
    var vungleAd: VungleNative?
    var onNativeLoaded: (() -> Void)?
    
    func loadNative(in vc: UIViewController, completion: @escaping () -> Void) {
        if !RemoteConfigManager.shared.nativeEnabled {
            completion()
            return
        }
        
        self.onNativeLoaded = completion
        self.lastVC = vc
        
        let order = AdPriority.nativeOrder
        tryLoadNative(priority: order, index: 0, vc: vc)
    }
    
    private func tryLoadNative(priority: [AdSDK], index: Int, vc: UIViewController) {
        if index >= priority.count {
            self.onNativeLoaded?()
            return
        }
        
        let sdk = priority[index]
        
        switch sdk {
        case .admob:
            print("Loading AdMob native…")
            AdMobNative.shared.delegate = self
            AdMobNative.shared.load(from: vc)
            
        case .applovin:
            print("Loading AppLovin native…")
            AppLovinNative.shared.delegate = self
            AppLovinNative.shared.load()
            
        case .vungle:
            print("Loading Vungle native…")
            VungleNativeService.shared.delegate = self
            VungleNativeService.shared.load()
        }
    }
}

extension NativeManager: NativeAdServiceDelegate, AppLovinNativeDelegate, VungleNativeServiceDelegate {
    func onNativeLoaded(_ ad: NativeAd) {
        admobAd = ad
        onNativeLoaded?()
    }
    
    func onNativeFailed() {
        guard let vc = lastVC else {
            onNativeLoaded?()
            return
        }
        
        tryLoadNative(priority: AdPriority.nativeOrder, index: 1, vc: vc)
    }
    
    func nativeLoaded(adView: MANativeAdView, ad: MAAd) {
        applovinView = adView
        onNativeLoaded?()
    }
    
    func nativeFailed() {
        guard let vc = lastVC else {
            onNativeLoaded?()
            return
        }
        
        tryLoadNative(priority: AdPriority.nativeOrder, index: 2, vc: vc)
    }
    
    func onNativeLoaded(ad: VungleNative) {
        vungleAd = ad
        onNativeLoaded?()
    }
}

