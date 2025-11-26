import Vapor

func routes(_ app: Application) throws {
  
  app.post("movies") { req async throws -> Movie in
    let movie = try req.content.decode(Movie.self)
    try await movie.save(on: req.db)
    return movie
  }
  
  // GET
  app.get("movies") { req async throws in
    try await Movie.query(on: req.db)
      .all()
  }
  
  // GET
  app.get("movies", ":id") { req async throws in
    guard let movie = try await Movie.find(req.parameters.get("id"), on: req.db) else {
      throw Abort(.badRequest)
    }
    return movie
  }
  
  // DELETE
  app.delete("movie", ":id") { req async throws in
    guard let movie = try await Movie.find(req.parameters.get("id"), on: req.db) else {
      throw Abort(.badRequest)
    }
    try await movie.delete(on: req.db)
    return movie
  }
  
  // UPDATE
  app.put("movies") { req async throws -> Movie in
    let movie = try req.content.decode(Movie.self)
    guard let movieToUpdate = try await Movie.find(movie.id, on: req.db) else {
      throw Abort(.badRequest)
    }
    movieToUpdate.title = movie.title
    try await movieToUpdate.update(on: req.db)
    return movieToUpdate
  }
}
