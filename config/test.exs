import Config

# Configure your database
#
# The MIX_TEST_PARTITION environment variable can be used
# to provide built-in test partitioning in CI environment.
# Run `mix help test` for more information.
config :wise_ones_tower_server, WiseOnesTowerServer.Repo,
  database: Path.expand("../wise_ones_tower_server_test.db", __DIR__),
  pool_size: 5,
  pool: Ecto.Adapters.SQL.Sandbox

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :wise_ones_tower_server, WiseOnesTowerServerWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "dw9HPe+tUlh90N+CUxZJ5XgR5qPLcA5njY7dJg/2rD2YUBMEuf3U46ggOqd14BMm",
  server: false

# In test we don't send emails
config :wise_ones_tower_server, WiseOnesTowerServer.Mailer, adapter: Swoosh.Adapters.Test

# Disable swoosh api client as it is only required for production adapters
config :swoosh, :api_client, false

# Print only warnings and errors during test
config :logger, level: :warning

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime

# Enable helpful, but potentially expensive runtime checks
config :phoenix_live_view,
  enable_expensive_runtime_checks: true
