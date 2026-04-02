defmodule HvacPro.Repo do
  use Ecto.Repo,
    otp_app: :hvac_pro,
    adapter: Ecto.Adapters.Postgres
end
