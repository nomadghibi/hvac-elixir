import Config

config :hvac_pro, HvacPro.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "hvac_pro_test#{System.get_env("MIX_TEST_PARTITION")}",
  pool: Ecto.Adapters.SQL.Sandbox,
  pool_size: System.schedulers_online() * 2

config :hvac_pro, HvacProWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "test_secret_key_base_replace_in_prod_at_least_64_chars_long_xxxxxxxxxx",
  server: false

config :hvac_pro, HvacPro.Mailer, adapter: Swoosh.Adapters.Test

config :swoosh, :api_client, false

config :logger, level: :warning

config :phoenix, :plug_init_mode, :runtime

config :oban, testing: :inline
