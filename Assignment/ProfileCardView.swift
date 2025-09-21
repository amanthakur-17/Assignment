//
//  ProfileCardView.swift
//  Assignment
//
//  Created by Aman on 21/09/25.
//

import SwiftUI

struct ProfileCardView: View {
    let profile: Profile
    
    var body: some View {
        HStack(spacing: 12) {
            
            // Profile image taking almost full card height
            AsyncImage(url: URL(string: profile.image)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 100, height: 140) // matches card height
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.white, lineWidth: 2))
            .offset(y: -15) // jump outside from top
            .padding(.leading, 12)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(profile.name)
                    .lineLimit(.max)
                    .font(.headline)
                    .foregroundColor(.black)
                Text(profile.email)
                    .lineLimit(.max)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                // Static Star Rating
                StarRatingView(rating: 4)
                
                //   Spacer()
                
                HStack {
                    Text("Age: \(profile.age), DOB: \(profile.dob)")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                    Spacer()
                    Button(action: {}) {
                        Text("Shop")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color(red: 220/255, green: 68/255, blue: 93/255),
                                        Color(red: 74/255, green: 40/255, blue: 70/255)
                                    ]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(16)
                    }
                }
            }
            .padding(.vertical, 12)
            .padding(.trailing, 12)
        }
        .frame(height: 150) // card height
        .background(RoundedRectangle(cornerRadius: 16).fill(Color.white))
        .shadow(color: .pink.opacity(0.2), radius: 5, x: 0, y: 3)
        .padding(.horizontal)
    }
}


// MARK: - Star Rating View
struct StarRatingView: View {
    var rating: Int = 4
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<5) { index in
                Image(systemName: index < rating ? "star.fill" : "star")
                    .foregroundColor(index < rating ? .pink : .gray.opacity(0.4))
                    .font(.system(size: 14))
            }
        }
    }
}
