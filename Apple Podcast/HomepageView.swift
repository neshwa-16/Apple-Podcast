//
//  HomepageView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 07/11/25.
//

import SwiftUI

struct HomepageView: View {
    var body: some View {
        
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 20) {
                    SectionView(
                        title: "You Might Like",
                        subtitle: "Based on your listening.",
                        items: [
                            "No Stupid Questions",
                            "Daybreak Asia",
                            "Science Vs"
                        ]
                    )
                    
                    SectionView(
                        title: "Popular Shows",
                        subtitle: "Updated weekly.",
                        items: [
                            "Classified",
                            "The Daily Ketchup",
                            "Planet Money"
                        ]
                    )
                }
                .padding()
            }
            .navigationTitle("Home")
            .commonToolbar()
        }
        
    }
}

struct SectionHeaderView: View {
    var title: String
    var subtitle: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.black)
                Image(systemName: "chevron.right")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Text(subtitle)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)
        }
        
    }
}

struct SectionView : View {
    var title: String
    var subtitle: String
    var items: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeaderView(title: title, subtitle: subtitle)
            ScrollView(.horizontal, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 10) {
                    HStack(alignment: .center, spacing: 20) {
                        ForEach(items, id: \.self) { item in
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.randompastel)
                                .frame(width: 140, height: 140)
                                .overlay(
                                    VStack(alignment: .leading) {
                                        Text(item)
                                            .font(.headline)
                                            .foregroundColor(.white)
                                            .padding(.horizontal, 8)
                                    }
                                )
                        }
                    }
                }
            }
            VStack(alignment: .leading) {
                Text("title")
                    .font(.title3)
                    .fontWeight(.semibold)
                Text("subtitle")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

extension Color {
    static var randompastel: Color {
        Color(
           hue: Double.random(in: 0...1),
           saturation: 0.4,
           brightness: 0.9
       )
    }
}

#Preview {
    HomepageView()
}
