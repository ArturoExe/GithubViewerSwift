//
//  ContentView.swift
//  GithubPageViewer
//
//  Created by Arturo Martinez on 5/21/26.
//


import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = GitHubViewModel()

    var body: some View {

        ScrollView {

            VStack(spacing: 20) {

                Text("GitHub Profile Viewer")
                    .font(.largeTitle)
                    .bold()

                TextField("Enter GitHub Username", text: $viewModel.username)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)

                Button {

                    viewModel.fetchUser()

                } label: {

                    Text("Search")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                        .padding(.horizontal)
                }

                if viewModel.isLoading {
                    ProgressView()
                }

                if !viewModel.errorMessage.isEmpty {

                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)
                }

                if let user = viewModel.user {

                    VStack(spacing: 16) {

                        AsyncImage(url: URL(string: user.avatarURL)) { image in

                            image
                                .resizable()
                                .scaledToFill()

                        } placeholder: {

                            ProgressView()
                        }
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())

                        Text(user.name ?? "No Name")
                            .font(.title2)
                            .bold()

                        Text("@\(user.login)")
                            .foregroundColor(.gray)

                        Text(user.bio ?? "No bio available")
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        HStack(spacing: 20) {

                            VStack {
                                Text("\(user.followers)")
                                    .bold()

                                Text("Followers")
                            }

                            VStack {
                                Text("\(user.following)")
                                    .bold()

                                Text("Following")
                            }

                            VStack {
                                Text("\(user.publicRepos)")
                                    .bold()

                                Text("Repos")
                            }
                        }
                        .padding()
                    }
                    .padding()
                }

                Spacer()
            }
            .padding(.top)
        }
    }
}

#Preview {
    ContentView()
}