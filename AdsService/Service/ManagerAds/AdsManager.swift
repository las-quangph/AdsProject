//
//  AdsManager.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

enum AdSDK {
    case admob, applovin, vungle
}

struct AdPriority {
//    static let order: [AdSDK] = [.admob, .applovin, .vungle]
    
    static var interOrder: [AdSDK] { RemoteConfigManager.shared.interPriority }
    static var rewardOrder: [AdSDK] { RemoteConfigManager.shared.rewardPriority }
    static var nativeOrder: [AdSDK] { RemoteConfigManager.shared.nativePriority }
    static var bannerOrder: [AdSDK] { RemoteConfigManager.shared.bannerPriority }
}

class AdsManager {
    static let shared = AdsManager()
    
    func loadAllAds() {
        InterstitialManager.shared.load()
        RewardedManager.shared.load()
        AppOpenManager.shared.loadAll()
    }
}
