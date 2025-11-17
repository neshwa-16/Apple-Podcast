//
//  Extension+Toolbar.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 10/11/25.
//

import SwiftUI

extension View {
    func commonToolbar() -> some View {
        modifier(CommonToolbarModifier())
    }
}

struct CommonToolbarModifier: ViewModifier {
    @State private var showProfile = false
    
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showProfile = true
                    }) {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 24))
                            .foregroundColor(.purple)
                    }
                }
            }
            .sheet(isPresented: $showProfile) {
                ProfileView()
            }
    }
}


