//
//  GitHubUser.swift
//  GithubPageViewer
//
//  Created by Arturo Martinez on 5/21/26.
//


import Foundation

struct GitHubUser: Codable {
    // JSON TO A MODEL (SWIFT)
    // If it takes too long to understand stay with only the user name and bio
    let login: String
    let name: String?
    let bio: String?
    let followers: Int
    let following: Int
    let publicRepos: Int
    let avatarURL: String

    //  GitHub JSON uses:
    //      public_repos
    // But Swift naming convention uses:
    //      publicRepos
    // So we map them:
    //      case publicRepos = "public_repos"
    enum CodingKeys: String, CodingKey {
        case login
        case name
        case bio
        case followers
        case following
        case publicRepos = "public_repos"
        case avatarURL = "avatar_url"
    }
}
