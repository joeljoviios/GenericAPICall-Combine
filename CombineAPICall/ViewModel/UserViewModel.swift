//
//  UserViewModel.swift
//  CombineAPICall
//
//  Created by Joel on 19/01/26.
//

import SwiftUI
import Combine
import Foundation

class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    private var cancellable: AnyCancellable?
    
    func fetchUser() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else {
            return
        }
        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [User].self, decoder: JSONDecoder())
            .replaceError(with: [])
            .receive(on: DispatchQueue.main)
            .assign(to: \.users, on: self)
    }
}


