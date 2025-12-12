//
//  Untitled.swift
//  AdsService
//
//  Created by Quang Phạm on 11/12/25.
//

import FirebaseRemoteConfig

class RemoteConfigManager {
    
    static let shared = RemoteConfigManager()
    private let remote = RemoteConfig.remoteConfig()
    
    init() {
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        remote.configSettings = settings
    }
    
    func fetch(completion: (() -> Void)? = nil) {
        remote.fetch { status, error in
            if let error = error {
                print("RemoteConfig fetch error: \(error.localizedDescription)")
            }
            
            if status == .success {
                self.remote.activate { changed, activateError in
                    if let activateError = activateError {
                        print("RemoteConfig activate error: \(activateError)")
                    } else {
                        print("RemoteConfig loaded & activated (changed: \(changed))")
                    }
                    completion?()
                }
            } else {
                print("RemoteConfig fetch status: \(status)")
                completion?()
            }
        }
    }
    
    var adsEnabled: Bool { remote["ads_enabled"].boolValue }
    var bannerEnabled: Bool { remote["ads_banner_enabled"].boolValue }
    var interEnabled: Bool { remote["ads_inter_enabled"].boolValue }
    var rewardEnabled: Bool { remote["ads_reward_enabled"].boolValue }
    var nativeEnabled: Bool {
        let value = remote["ads_native_enabled"].boolValue
        return value
    }
    var appOpenEnabled: Bool { remote["ads_appopen_enabled"].boolValue }
    
    func parsePriority(_ key: String) -> [AdSDK] {
        let rawValue = remote[key].stringValue ?? ""
        
        if rawValue.isEmpty {
            let defaultOrder: [AdSDK] = [.admob, .applovin, .vungle]
            return defaultOrder
        }
        
        let components = rawValue.split(separator: ",")
        let sdks = components.compactMap { substring -> AdSDK? in
            let trimmed = substring.trimmingCharacters(in: .whitespaces).lowercased()
            switch trimmed {
            case "admob":
                return .admob
            case "applovin", "max":
                return .applovin
            case "vungle":
                return .vungle
            default:
                return nil
            }
        }
        
        if sdks.isEmpty {
            let defaultOrder: [AdSDK] = [.admob, .applovin, .vungle]
            return defaultOrder
        }
        return sdks
    }
    
    var interPriority: [AdSDK] { parsePriority("ads_inter_priority") }
    var rewardPriority: [AdSDK] { parsePriority("ads_reward_priority") }
    var nativePriority: [AdSDK] {
        let priority = parsePriority("ads_native_priority")
        return priority
    }
    var bannerPriority: [AdSDK] { parsePriority("ads_banner_priority") }
}
