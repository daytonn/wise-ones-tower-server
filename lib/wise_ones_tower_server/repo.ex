defmodule WiseOnesTowerServer.Repo do
  use Ecto.Repo,
    otp_app: :wise_ones_tower_server,
    adapter: Ecto.Adapters.SQLite3
end
