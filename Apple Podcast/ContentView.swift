//
//  ContentView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 07/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        VStack(spacing: 20) {
            
            Spacer(minLength: 40)
            
            Image("podcast")
                .resizable()
                .frame(width: 80, height: 80)
                .padding(.bottom, 10)
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Welcome to Apple Podcasts")
                    .font(.system(size: 22, weight: .bold, design: .default))
                    
                Text("Listen to millions of free podcasts. Get personalized recommendations, discover new shows, and more.")
                    .font(.system(size: 22, weight: .light, design: .default))
                    .foregroundStyle(.secondary)
                    
                Spacer()
                
                VStack(alignment: .leading, spacing: 13) {
                    Image("podcast")
                        .resizable()
                        .frame(width: 30, height: 30)
                    
                    Text("The podcasts subscriptions you purchase in Apple Podcasts are associated with your Apple Account. Your device trust score is used to prevent fraud. Data about your podcast listening and interactions is collected to improve and personalize the service and is not associated with your Apple Account. [See how your data is managed...](https://www.apple.com)")
                        .font(.system(size: 12, weight: .light, design: .default))
                        .tint(.purple)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 35)
            
            Button(action: {
                
            }, label: {
                Text("Continue")
                        .font(.system(size: 18, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 25))
                        .padding(.horizontal, 24)
            })
            
            
        }
    }
}

#Preview {
    ContentView()
}
