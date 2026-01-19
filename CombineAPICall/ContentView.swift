//
//  ContentView.swift
//  CombineAPICall
//
//  Created by Joel on 19/01/26.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel = UserViewModel()
    var body: some View {
        VStack {
            Button(action: {
                viewModel.fetchUser()
            }) {
                Text("Fetch Users")
                    .padding()
                    .background(.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            List(viewModel.users, id: \.id) { user in
                Text(user.title)
            }
        }
        .padding()
    }
}

//#Preview {
//    ContentView()
//}
