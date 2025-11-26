import Vapor
import Fluent
import FluentPostgresDriver

// configures your application
public func configure(_ app: Application) async throws {
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))

  // 連接 資料庫
    let configuration = SQLPostgresConfiguration(
        hostname: "127.0.0.1",
        port: 5432,
        username: "postgres",
        password: "password",
        database: "mydb",
        tls: .disable
    )
    
  // reigster migration
  app.migrations.add(CreateMoviesTableMigration())
  
  // step 1: run migration -> swift run Run migrate

    app.databases.use(
        .postgres(
            configuration: configuration,
            maxConnectionsPerEventLoop: 1,
            connectionPoolTimeout: .seconds(5)
        ),
        as: .psql
    )

    try routes(app)
}
