//
//  ObsudimAppApp.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 25.03.2025.
//

import SwiftUI
import UIKit

@main
struct ObsudimAppApp: App {

    @StateObject var tabBarVM = TabBarViewModel()
    @StateObject private var viewModel = AuthViewModel()
    
    var body: some Scene {
        WindowGroup {
                LoginView()
                    .environmentObject(viewModel)
                    .environmentObject(tabBarVM)
        }
    }
}
