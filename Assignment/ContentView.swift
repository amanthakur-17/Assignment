//
//  CustomTabBar.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 2 // Profile as default
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Main content
            Group {
                switch selectedTab {
                case 0:
                    Text("Home Screen")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white)
                case 1:
                    Text("Search Screen")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white)
                case 2:
                    ProfilesScreen()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white)
                default:
                    Text("Other")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white)
                }
            }
            
            // Tab bar always pinned at bottom
            CustomTabBar(selected: $selectedTab)
        }
        .ignoresSafeArea(edges: .bottom) // let tabbar reach device bottom
    }
}

