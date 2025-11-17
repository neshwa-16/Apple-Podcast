//
//  SearchView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 10/11/25.
//

import SwiftUI

struct SearchView: View {
    
    @State var searchText : String = ""
    
    let podcasts = ["Science Vs", "Planet Money", "The Daily", "Hard Fork", "Waveform"]

    var filteredPodcasts: [String] {
        searchText.isEmpty ? podcasts :
        podcasts.filter { $0.localizedCaseInsensitiveContains(searchText) }
    }
    
    let columns: [GridItem] = Array(repeating: .init(.flexible(), spacing: 16), count: 2)
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(filteredPodcasts, id: \.self) { item in
                        GridView(title: item)
                            //.frame(height: 120)
                    }
                }
            }
            .padding()
            .navigationTitle("Search")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Shows, Episodes, and More")
            .commonToolbar()
        }
    }
}

struct GridView: View {
    var title: String = ""
    
    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.randompastel)
            .frame(height: 140) // give fixed height
            .overlay(
                VStack {
                    HStack {
                        Spacer()
                        Image("podcast")
                            .resizable()
                            .frame(width: 80, height: 80)
                            .padding(10)
                    }
                    Spacer()
                    HStack {
                        Text(title)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.leading)
                            .padding([.leading, .bottom], 10)
                        Spacer()
                    }
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: 12)) // ensures image/text never overflow
    }
}

#Preview {
    SearchView()
}
