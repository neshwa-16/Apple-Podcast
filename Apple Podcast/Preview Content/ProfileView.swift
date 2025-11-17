//
//  ProfileView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 10/11/25.
//

import SwiftUI

struct ProfileView: View {
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    NavigationLink(destination: Text("Privacy Settings")) {
                        VStack(alignment: .leading) {
                            Text("Neshwa")
                            Text("neshwa @gmail..om")
                                .lineLimit(2)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                            
                Section(content: {
                    NavigationLink(destination: Text("Notifications")) {
                        Text("Notifications")
                    }
                    NavigationLink(destination: Text("Manage Favorite Categories")) {
                        Text("Manage Favorite Categories")
                    }
                }, header: {
                    Text("SETTINGS")
                })
                
                Section {
                    Text("Manage Subscriptions")
                        .foregroundStyle(.purple)
                    Text("Redeem Gift Card or Code")
                        .foregroundStyle(.purple)
                    Text("Send Gift Card by Email")
                        .foregroundStyle(.purple)
                    Text("Add Funds to Apple Account")
                        .foregroundStyle(.purple)
                }
                
                Section(content: {
                    Text("Podcasts Settings")
                        .foregroundStyle(.purple)
                    Text("Notifications Settings")
                        .foregroundStyle(.purple)
                }, header: {
                    Text("DEVICE SETTINGS")
                })
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Account")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .tint(.purple)
                }
            }
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

#Preview {
    ProfileView()
}
