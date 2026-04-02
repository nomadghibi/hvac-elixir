defmodule HvacPro.Memberships.Membership do
  use Ecto.Schema
  import Ecto.Changeset

  schema "memberships" do
    field :plan_name, :string
    field :status, :string, default: "active"
    # active | expired | cancelled | pending_renewal
    field :start_date, :date
    field :end_date, :date
    field :price, :decimal, precision: 10, scale: 2
    field :billing_cycle, :string, default: "annual"  # monthly | annual
    field :visits_per_year, :integer, default: 2
    field :visits_used, :integer, default: 0
    field :next_visit_due, :date
    field :auto_renew, :boolean, default: true
    field :auto_schedule, :boolean, default: false
    field :notes, :string
    field :reminder_sent_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :customer, HvacPro.Customers.Customer
    has_many :jobs, HvacPro.Operations.Job

    timestamps(type: :utc_datetime)
  end

  def changeset(membership, attrs) do
    membership
    |> cast(attrs, [:plan_name, :status, :start_date, :end_date, :price,
                    :billing_cycle, :visits_per_year, :visits_used, :next_visit_due,
                    :auto_renew, :auto_schedule, :notes, :owner_id, :customer_id])
    |> validate_required([:plan_name, :owner_id, :customer_id, :start_date])
    |> validate_inclusion(:status, ~w(active expired cancelled pending_renewal))
    |> validate_inclusion(:billing_cycle, ~w(monthly annual))
  end

  def days_until_expiry(%__MODULE__{end_date: end_date}) when not is_nil(end_date) do
    Date.diff(end_date, Date.utc_today())
  end
  def days_until_expiry(_), do: nil
end
