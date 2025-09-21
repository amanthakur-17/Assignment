//
//  ProfileViewModel.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//
import SwiftUI

class ProfileViewModel: ObservableObject {
    @Published var profiles: [Profile] = []
    @Published var page = 1
    @Published var isLoading = false
    private let limit = 10
    
    func fetchProfiles(reset: Bool = false) {
        guard !isLoading else { return }
        isLoading = true
        
        if reset {
            page = 1
            profiles.removeAll()
        }
        
        let urlString = "https://core-apis.a1apps.co/ios/interview-details?page=\(page)&limit=\(limit)"
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            DispatchQueue.main.async {
                self.isLoading = false
            }
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
                    DispatchQueue.main.async {
                        self.profiles.append(contentsOf: decoded.data)
                        self.page += 1
                    }
                } catch {
                    print("Decoding error:", error)
                }
            }
        }.resume()
    }
}
