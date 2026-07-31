//
//  TrueMathApp.swift
//  TrueMath
//
//  Created by LA6_mac05 on 7/6/26.
//

import SwiftUI
import FirebaseCore
 
@main
struct TrueMathApp: App {
    
    init () {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
