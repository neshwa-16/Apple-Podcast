//
//  LibraryView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 10/11/25.
//

import SwiftUI

struct LibraryView: View {
    
    @State private var showSearch = false
    @State private var showAlert = false
    @State var urlText : String = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack(spacing: 20) {
                    VStack {
                        Text("No Shows Yet?")
                            .font(.title)
                            .bold()
                        
                        Text("Use the browse tab to discover powerful new stories, or search for your favorite shows to start listening now. Don't forget to subscribe to your favorite podcasts!")
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    
                    VStack(spacing: 20) {
                        Button(action: {
                            showSearch = true
                        }, label: {
                            Text("Search For a Podcast")
                                .tint(.purple)
                        })
                        
                        Button(action: {
                            showAlert = true
                        }, label: {
                            Text("Follow a Show by URL...")
                                .tint(.purple)
                        })
                    }
                }
                
                if showAlert {
                    CustomAlertView(isPresented: $showAlert, urlText: $urlText)
                        .transition(.opacity)
                }
            }
            .navigationTitle("Library")
            .navigationDestination(isPresented: $showSearch, destination: {
                SearchView()
            })
            .commonToolbar()
        }
        .animation(.easeInOut, value: showAlert)

    }
}

struct CustomAlertView: View {
    @Binding var isPresented: Bool
    @Binding var urlText: String

    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()

            VStack(spacing: 10) {
                Text("Add Podcast")
                    .font(.headline)
                
                Text("Follow a show by URL")
                    .foregroundColor(.secondary)
                
                TextField("Podcast URL", text: $urlText)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal)

                HStack {
                    Button("Cancel") {
                        isPresented = false
                    }
                    .foregroundColor(.purple)
                    
                    Spacer()

                    Button("Follow") {
                        print("Follow: \(urlText)")
                        isPresented = false
                    }
                    .foregroundColor(.purple)
                    .bold()
                }
                .padding(.horizontal)
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(14)
            .shadow(radius: 10)
            .padding(.horizontal, 40)
        }
    }
}


#Preview {
    LibraryView()
}
