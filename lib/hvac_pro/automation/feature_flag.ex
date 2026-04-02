defmodule HvacPro.Automation.FeatureFlag do
  use Ecto.Schema
  import Ecto.Changeset

  schema "ai_feature_flags" do
    field :feature_key, :string
    # ai.missed_call_textback | ai.lead_acknowledgment | ai.estimate_followup
    # ai.invoice_reminders | ai.review_requests | ai.daily_digest
    field :enabled, :boolean, default: false
    field :config, :map, default: %{}

    belongs_to :owner, HvacPro.Accounts.User

    timestamps(type: :utc_datetime)
  end

  def changeset(flag, attrs) do
    flag
    |> cast(attrs, [:feature_key, :enabled, :config, :owner_id])
    |> validate_required([:feature_key, :owner_id])
    |> unique_constraint([:feature_key, :owner_id])
  end

  def enabled?(%__MODULE__{enabled: enabled}), do: enabled
  def enabled?(nil), do: false
end
