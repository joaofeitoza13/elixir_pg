import Config

config :elixir_api, ecto_repos: [ElixirApi.Repo]

config :elixir_api, ElixirApi.Repo,
  username: "root",
  password: "root",
  hostname: "localhost",
  database: "elixir_api_dev",
  port: 3306
