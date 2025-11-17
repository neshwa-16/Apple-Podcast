//
//  TestView.swift
//  Apple Podcast
//
//  Created by Neshwa Parveen on 11/11/25.
//

import SwiftUI

struct MultiSectionFormView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var notifications = false
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Username", text: .constant(""))
                SecureField("Password", text: .constant(""))
                Toggle("Remember Me", isOn: .constant(true))
                
                Button("Login") {
                    // login action
                }
            }
            .navigationTitle("Edit Profile")
        }
    }
}


struct DetailView: View {
    var body: some View {
        Text("This is the detail view")
            .navigationTitle("Detail")
    }
}

#Preview {
    MultiSectionFormView()
}
