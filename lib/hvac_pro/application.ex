defmodule HvacPro.Application do
  @moduledoc false
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      HvacProWeb.Telemetry,
      HvacPro.Repo,
      {DNSCluster, query: Application.get_env(:hvac_pro, :dns_cluster_query, :ignore)},
      {Phoenix.PubSub, name: HvacPro.PubSub},
      {Finch, name: HvacPro.Finch},
      {Oban, Application.fetch_env!(:hvac_pro, Oban)},
      HvacProWeb.Endpoint
    ]

    opts = [strategy: :one_for_one, name: HvacPro.Supervisor]
    Supervisor.start_link(children, opts)
  end

  @impl true
  def config_change(changed, _new, removed) do
    HvacProWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
