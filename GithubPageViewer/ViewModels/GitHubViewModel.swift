//
//  GitHubViewModel.swift
//  GithubPageViewer
//
//  Created by Arturo Martinez on 5/21/26.
//


import Foundation

class GitHubViewModel: ObservableObject {

    @Published var user: GitHubUser?
    @Published var username: String = ""
    @Published var isLoading = false
    @Published var errorMessage = ""

    func fetchUser() {

        guard !username.isEmpty else {
            errorMessage = "Please enter a username"
            return
        }

        isLoading = true
        errorMessage = ""

        let urlString = "https://api.github.com/users/\(username)"

        guard let url = URL(string: urlString) else {
            errorMessage = "Invalid URL"
            isLoading = false
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            ///
            //  MARK: Why Networking Is Asynchronous
            /// API requests take time.
            /// If networking ran on the main thread:
            /// the UI would freeze
            /// So Swift uses background threads automatically.
        
            
            
            //  MARK: Why We Use DispatchQueue.main.async???
            /// Networking happens in the background.
            //  MARK: BUT:
            /// UI updates MUST happen on the main thread
            //  MARK: Without this:
            /// crashes may happen and UI updates become unsafe
            
            DispatchQueue.main.async {
                self.isLoading = false
            }
            
            // Make sure there is an errir
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                }
                return
            }

            // make sure there is data
            guard let data = data else {
                DispatchQueue.main.async {
                    self.errorMessage = "No data received"
                }
                return
            }

            // if data exists decoded
            // that means
            // JSON to Swift
            
            do {
                let decodedUser = try JSONDecoder().decode(GitHubUser.self, from: data)

                DispatchQueue.main.async {
                    self.user = decodedUser
                }

            } catch {

                DispatchQueue.main.async {
                    self.errorMessage = "User not found"
                    self.user = nil
                }
            }

            // Resumes the task, if it is suspended.
        }.resume()
    }
}
