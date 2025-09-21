//
//  CustomTabBar.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//

import SwiftUI

struct Profile: Identifiable, Codable {
    let id = UUID()
    let image: String
    let email: String
    let name: String
    let age: Int
    let dob: String
    
    enum CodingKeys: String, CodingKey {
        case image, email, name, age, dob
    }
}

struct APIResponse: Codable {
    let data: [Profile]
}










