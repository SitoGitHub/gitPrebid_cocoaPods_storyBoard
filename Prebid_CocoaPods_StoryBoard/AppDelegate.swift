//
//  AppDelegate.swift
//  Prebid_CocoaPods_StoryBoard
//
//  Created by Aleksei Grachev on 13/04/25.
//

import UIKit
import GoogleMobileAds
import PrebidMobile

//import VeonPrebidMobileGAMEventHandlers

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    // MARK: Constants

    private enum Constant {
        
        static let prebidServerUrl = "https://prebid.kazdsp.com/openrtb2/auction"
     //   static let prebidServerUrl = "https://prebid-01.veonadx.com/openrtb2/auction"
        
    }

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Set account id and custom Prebid server URL
     //   Prebid.shared.prebidServerAccountId = "com.olsoft.mats.prod"
//        Prebid.shared.prebidServerAccountId = "uz.beeline.odp"
        Prebid.shared.prebidServerAccountId = "kz.beeline.odp"
//        Prebid.shared.prebidServerAccountId = "com.banglalink.toffee"
      //  Prebid.shared.prebidServerAccountId = "test"// Replace BUNDLE_ID with your app's Bundle ID.
        Prebid.shared.logLevel = .debug
        
        // Initialize Prebid SDK
        do {
            try Prebid.initializeSDK(serverURL: Constant.prebidServerUrl,
                                     gadMobileAdsVersion: string(for: MobileAds.shared.versionNumber)) { status, error in
                
                switch status {
                case .succeeded:
                    print("Prebid SDK successfully initialized")
                    Prebid.shared.timeoutMillis = 3000
                case .failed:
                    if let error = error {
                        print("An error occurred during Prebid SDK initialization: \(error.localizedDescription)")
                    }
                default:
                    break
                }
            }
        } catch {
            print("Failed to start Prebid SDK: \(error.localizedDescription)")
        }
        MobileAds.shared.start()
        
        
      //  AdMobUtils.initializeGAD()
    //    GAMUtils.shared.initializeGAM()
        
        
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }


}

