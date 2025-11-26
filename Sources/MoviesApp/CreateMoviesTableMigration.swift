//
//  File.swift
//  MoviesApp
//
//  Created by Dawei Hao on 2025/11/23.
//

import Foundation
import Fluent

struct CreateMoviesTableMigration: AsyncMigration {
    
    func prepare(on db: Database) async throws {
        try await db.schema("movies")
            .id()                                  // 自動建立 UUID id
            .field("title", .string, .required)    // title 欄位
            .create()
    }
    
    func revert(on db: Database) async throws {
        try await db.schema("movies").delete()
    }
}
