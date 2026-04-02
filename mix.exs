defmodule HvacPro.MixProject do
  use Mix.Project

  def project do
    [
      app: :hvac_pro,
      version: "0.1.0",
      elixir: "~> 1.17",
      elixirc_paths: elixirc_paths(Mix.env()),
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps()
    ]
  end

  def application do
    [
      mod: {HvacPro.Application, []},
      extra_applications: [:logger, :runtime_tools, :crypto]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp deps do
    [
      # Phoenix core
      {:phoenix, "~> 1.7.14"},
      {:phoenix_live_view, "~> 1.0.0"},
      {:phoenix_live_dashboard, "~> 0.8.3"},
      {:phoenix_html, "~> 4.1"},
      {:phoenix_ecto, "~> 4.6"},

      # Ecto + PostgreSQL
      {:ecto_sql, "~> 3.12"},
      {:postgrex, "~> 0.19"},

      # Auth
      {:bcrypt_elixir, "~> 3.1"},
      {:ueberauth, "~> 0.10"},
      {:ueberauth_google, "~> 0.12"},
      {:pot, "~> 1.0"},

      # Background jobs
      {:oban, "~> 3.0"},

      # Email
      {:swoosh, "~> 1.16"},
      {:finch, "~> 0.18"},

      # SMS
      {:ex_twilio, "~> 0.9"},

      # Payments
      {:stripity_stripe, "~> 3.2"},

      # HTTP client (AI / external APIs)
      {:req, "~> 0.5"},

      # Timezone
      {:tzdata, "~> 1.1"},

      # Asset pipeline
      {:esbuild, "~> 0.8", runtime: Mix.env() == :dev},
      {:tailwind, "~> 0.2", runtime: Mix.env() == :dev},
      {:heroicons,
       github: "tailwindlabs/heroicons",
       tag: "v2.1.1",
       sparse: "optimized",
       app: false,
       compile: false,
       depth: 1},

      # Observability
      {:telemetry_metrics, "~> 1.0"},
      {:telemetry_poller, "~> 1.1"},
      {:logger_json, "~> 6.1"},

      # Utilities
      {:jason, "~> 1.4"},
      {:dns_cluster, "~> 0.1"},
      {:bandit, "~> 1.5"},

      # Testing
      {:ex_machina, "~> 2.8", only: [:test, :dev]},
      {:faker, "~> 0.18", only: [:test, :dev]},
      {:mox, "~> 1.1", only: :test},
      {:floki, ">= 0.30.0", only: :test}
    ]
  end

  defp aliases do
    [
      setup: ["deps.get", "ecto.setup", "assets.setup", "assets.build"],
      "ecto.setup": ["ecto.create", "ecto.migrate", "run priv/repo/seeds.exs"],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      test: ["ecto.create --quiet", "ecto.migrate --quiet", "test"],
      "assets.setup": ["tailwind.install --if-missing", "esbuild.install --if-missing"],
      "assets.build": ["tailwind hvac_pro", "esbuild hvac_pro"],
      "assets.deploy": [
        "tailwind hvac_pro --minify",
        "esbuild hvac_pro --minify",
        "phx.digest"
      ]
    ]
  end
end
