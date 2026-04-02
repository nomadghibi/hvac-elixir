defmodule HvacPro.Customers.Lead do
  use Ecto.Schema
  import Ecto.Changeset

  schema "leads" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :service_type, :string
    field :message, :string
    field :source, :string, default: "website"  # website | phone | referral | vapi | widget
    field :status, :string, default: "new"       # new | contacted | qualified | converted | lost
    field :urgency, :string
    field :category, :string
    field :confidence, :float
    field :suggested_reply, :string
    field :ai_triaged_at, :utc_datetime
    field :converted_customer_id, :integer
    field :opt_out_sms, :boolean, default: false

    belongs_to :owner, HvacPro.Accounts.User

    timestamps(type: :utc_datetime)
  end

  def changeset(lead, attrs) do
    lead
    |> cast(attrs, [:name, :email, :phone, :service_type, :message, :source,
                    :status, :urgency, :category, :confidence, :suggested_reply,
                    :ai_triaged_at, :converted_customer_id, :opt_out_sms, :owner_id])
    |> validate_required([:name, :owner_id])
    |> validate_inclusion(:status, ~w(new contacted qualified converted lost))
    |> validate_inclusion(:source, ~w(website phone referral vapi widget manual))
  end

  def triage_changeset(lead, attrs) do
    lead
    |> cast(attrs, [:category, :urgency, :confidence, :suggested_reply, :status])
    |> put_change(:ai_triaged_at, DateTime.utc_now() |> DateTime.truncate(:second))
  end
end
