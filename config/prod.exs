import Config

config :hvac_pro, HvacProWeb.Endpoint,
  cache_static_manifest: "priv/static/cache_manifest.json"

config :hvac_pro, HvacPro.Mailer,
  adapter: Swoosh.Adapters.Resend,
  api_key: {:system, "RESEND_API_KEY"}

config :logger, level: :info

config :logger, :console, format: "$message\n"
