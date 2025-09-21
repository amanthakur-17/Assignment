//
//  CustomTabBar.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//
import Foundation
import SwiftUI

struct CustomTabBar: View {
    @Binding var selected: Int
    
    var body: some View {
        HStack {
            TabBarItem(icon: "house.fill", index: 0, selected: $selected)
            TabBarItem(icon: "magnifyingglass", index: 1, selected: $selected)
            TabBarItem(icon: "person.fill", index: 2, selected: $selected, isProfile: true)
            TabBarItem(icon: "bell.fill", index: 3, selected: $selected)
            TabBarItem(icon: "line.3.horizontal", index: 4, selected: $selected)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background(Color.white.ignoresSafeArea(edges: .bottom))
        .shadow(radius: 5)
    }
}

struct TabBarItem: View {
    let icon: String
    let index: Int
    @Binding var selected: Int
    var isProfile: Bool = false
    
    var body: some View {
        Button(action: {
            selected = index
        }) {
            Image(systemName: icon)
                .font(.system(size: selected == index
                              ? (isProfile ? 34 : 28)   // Bigger when selected
                              : (isProfile ? 28 : 24))) // Smaller otherwise
                .foregroundColor(selected == index ? .blue : .gray)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .offset(y: selected == index && isProfile ? -10 : 0) // Pop effect
        }
    }
}
