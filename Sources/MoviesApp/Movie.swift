//
//  File.swift
//  MoviesApp
//
//  Created by Dawei Hao on 2025/11/23.
//

import Foundation
import Fluent
import Vapor

final class Movie: Model, Content, @unchecked Sendable {

    static let schema: String = "movies"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "title")
    var title: String

    init() { }

    init(id: UUID? = nil, title: String) {
        self.id = id
        self.title = title
    }
}
