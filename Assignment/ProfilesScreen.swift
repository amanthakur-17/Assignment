//
//  ProfilesScreen.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//
import SwiftUI

struct ProfilesScreen: View {
    @StateObject private var vm = ProfileViewModel()
    
    var body: some View {
        
        ZStack(alignment: .top) {
            
            // Gradient Header
            LinearGradient(colors: [
                
                Color(red: 74/255, green: 40/255, blue: 70/255), Color(red: 220/255, green: 68/255, blue: 93/255)
            ],
                           startPoint: .top,
                           endPoint: .bottom)
            .frame(height: 300)
            .ignoresSafeArea()
            VStack(spacing: 16) {
                // Top navigation bar
                HStack {
                    Button(action: {
                        // Back action here
                    }) {
                        Image(systemName: "chevron.left")
                            .font(.title2)
                            .foregroundColor(.white)
                            .padding(8)
                    }

                    Spacer()

                    Button(action: {
                        // More options action
                    }) {
                        Image(systemName: "ellipsis")
                            .font(.title2)
                            .foregroundColor(.white)
                            .rotationEffect(.degrees(90)) // vertical dots
                            .padding(8)
    
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20) // safe area spacing

                VStack(spacing: 16) {
                    // Header
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Summer")
                            .font(.largeTitle).bold()
                            .foregroundColor(.white)
                            .padding(.leading,16)
                        Text("\(vm.profiles.count) Wardrobes")
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.leading,16)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                // List
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(vm.profiles) { profile in
                            ZStack {
                                // Background layer 1
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color(red: 254/255, green: 247/255, blue: 247/255)) // light tone
                                    .frame(height: 200)
                                    .offset(y: 5)
                                    .padding(.horizontal, 4)
                                // Background layer 2
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color(red: 251/255, green: 240/255, blue: 247/255)) // light tone
                                    .frame(height: 190)
                                    .offset(y: 8)
                                    .padding(.horizontal, 4)
                                    .padding(.bottom, 5)
                                
                                // Background layer 3
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(Color(red: 249/255, green: 222/255, blue: 230/255)) // deeper tone
                                    .frame(height: 170)
                                    .offset(y: 10)
                                    .padding(.horizontal, 18)
                                    .padding(.bottom, 10)
                                
                                ProfileCardView(profile: profile)
                            }
                            .onAppear {
                                if profile.id == vm.profiles.last?.id {
                                    vm.fetchProfiles()
                                }
                            }
                        }
                        
                        if vm.isLoading {
                            ProgressView().padding()
                        }
                    }
                    .padding(.top, 20)
                }
            }
        }
        .onAppear {
            if vm.profiles.isEmpty {
                vm.fetchProfiles(reset: true)
            }
        }
 
    }
}

// MARK: - Preview
struct ProfilesScreen_Previews: PreviewProvider {
    static var previews: some View {
        ProfilesScreen()
    }
}
