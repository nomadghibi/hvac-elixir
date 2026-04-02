import Config

config :hvac_pro,
  ecto_repos: [HvacPro.Repo],
  generators: [timestamp_type: :utc_datetime]

config :hvac_pro, HvacProWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: HvacProWeb.ErrorHTML, json: HvacProWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: HvacPro.PubSub,
  live_view: [signing_salt: "hvac_pro_lv"]

config :hvac_pro, HvacPro.Mailer, adapter: Swoosh.Adapters.Local

config :swoosh, :api_client, Swoosh.ApiClient.Finch

config :esbuild,
  version: "0.17.11",
  hvac_pro: [
    args: ~w(js/app.js --bundle --target=es2017 --outdir=../priv/static/assets --external:/fonts/* --external:/images/*),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => Path.expand("../deps", __DIR__)}
  ]

config :tailwind,
  version: "3.4.3",
  hvac_pro: [
    args: ~w(
      --config=tailwind.config.js
      --input=css/app.css
      --output=../priv/static/assets/app.css
    ),
    cd: Path.expand("../assets", __DIR__)
  ]

config :logger, :console,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :oban,
  repo: HvacPro.Repo,
  plugins: [Oban.Plugins.Pruner],
  queues: [
    default: 10,
    notifications: 20,
    reminders: 10,
    ai_workflows: 5,
    billing: 5,
    digest: 2
  ]

config :ueberauth, Ueberauth,
  providers: [
    google: {Ueberauth.Strategy.Google, [default_scope: "email profile"]}
  ]

config :elixir, :time_zone_database, Tzdata.TimeZoneDatabase

import_config "#{config_env()}.exs"
