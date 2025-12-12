//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import AppLovinSDK

class AppLovinInterstitial: NSObject, MAAdDelegate {
    static let shared = AppLovinInterstitial()

    private var interstitial: MAInterstitialAd?
    var onLoaded: (() -> Void)?
    private var retry = 0.0
    var isReady: Bool { return interstitial?.isReady ?? false }

    func load() {
        interstitial = MAInterstitialAd(adUnitIdentifier: LovinUnitConfig.interstitial)
        interstitial?.delegate = self
        interstitial?.load()
    }

    func show() {
        guard let ad = interstitial, ad.isReady else {
            load()
            return
        }
        ad.show()
    }

    func didLoad(_ ad: MAAd) {
        retry = 0
        onLoaded?()
        onLoaded = nil
    }

    func didHide(_ ad: MAAd) {
        interstitial?.load()
    }
    
    func didFailToLoadAd(forAdUnitIdentifier adUnitIdentifier: String, withError error: MAError) {
        
    }
    
    func didDisplay(_ ad: MAAd) {
        
    }
    
    func didClick(_ ad: MAAd) {
        
    }
    
    func didFail(toDisplay ad: MAAd, withError error: MAError) {
        
    }
}
