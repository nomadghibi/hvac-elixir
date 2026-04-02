defmodule HvacPro.Customers.Customer do
  use Ecto.Schema
  import Ecto.Changeset

  schema "customers" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :phone2, :string
    field :type, :string, default: "residential"  # residential | commercial
    field :company_name, :string
    field :address, :string
    field :city, :string
    field :state, :string
    field :zip, :string
    field :notes, :string
    field :tags, {:array, :string}, default: []
    field :opt_out_sms, :boolean, default: false
    field :opt_out_email, :boolean, default: false
    field :source, :string
    field :rating, :integer
    field :deleted_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    has_many :jobs, HvacPro.Operations.Job
    has_many :quotes, HvacPro.Finance.Quote
    has_many :invoices, HvacPro.Finance.Invoice
    has_many :equipment, HvacPro.Operations.Equipment
    has_many :memberships, HvacPro.Memberships.Membership

    timestamps(type: :utc_datetime)
  end

  def changeset(customer, attrs) do
    customer
    |> cast(attrs, [:name, :email, :phone, :phone2, :type, :company_name, :address,
                    :city, :state, :zip, :notes, :tags, :opt_out_sms, :opt_out_email,
                    :source, :rating, :owner_id])
    |> validate_required([:name, :owner_id])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, allow_nil: true)
    |> validate_inclusion(:type, ~w(residential commercial))
  end

  def soft_delete_changeset(customer) do
    change(customer, deleted_at: DateTime.utc_now() |> DateTime.truncate(:second))
  end
end
