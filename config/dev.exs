import Config

config :hvac_pro, HvacPro.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "hvac_pro_dev",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

config :hvac_pro, HvacProWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "dev_secret_key_base_replace_in_prod_at_least_64_chars_long_xxxxxxxxxx",
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:hvac_pro, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:hvac_pro, ~w(--watch)]}
  ]

config :hvac_pro, HvacProWeb.Endpoint,
  live_reload: [
    patterns: [
      ~r"priv/static/(?!uploads/).*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/hvac_pro_web/(controllers|live|components)/.*(ex|heex)$"
    ]
  ]

config :hvac_pro, HvacPro.Mailer, adapter: Swoosh.Adapters.Local

config :logger, level: :debug

config :phoenix, :plug_init_mode, :runtime

config :phoenix_live_view, debug_heex_annotations: true, profile_events: true
