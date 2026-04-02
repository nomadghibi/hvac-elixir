defmodule HvacPro.Finance.Quote do
  use Ecto.Schema
  import Ecto.Changeset

  schema "quotes" do
    field :number, :string
    field :title, :string
    field :status, :string, default: "draft"
    # draft | sent | accepted | declined | expired
    field :subtotal, :decimal, precision: 10, scale: 2
    field :tax_rate, :decimal, precision: 5, scale: 4, default: "0.0"
    field :tax_amount, :decimal, precision: 10, scale: 2, default: "0.0"
    field :discount_amount, :decimal, precision: 10, scale: 2, default: "0.0"
    field :total, :decimal, precision: 10, scale: 2
    field :notes, :string
    field :terms, :string
    field :valid_until, :date
    field :sent_at, :utc_datetime
    field :viewed_at, :utc_datetime
    field :accepted_at, :utc_datetime
    field :declined_at, :utc_datetime
    field :accept_token, :string
    field :pdf_url, :string
    field :deleted_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :customer, HvacPro.Customers.Customer
    belongs_to :job, HvacPro.Operations.Job
    has_many :line_items, HvacPro.Finance.LineItem, where: [entity_type: "quote"]

    timestamps(type: :utc_datetime)
  end

  def changeset(quote, attrs) do
    quote
    |> cast(attrs, [:title, :status, :subtotal, :tax_rate, :tax_amount, :discount_amount,
                    :total, :notes, :terms, :valid_until, :owner_id, :customer_id, :job_id])
    |> validate_required([:owner_id, :customer_id])
    |> validate_inclusion(:status, ~w(draft sent accepted declined expired))
    |> maybe_generate_number()
  end

  def send_changeset(quote) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)
    token = :crypto.strong_rand_bytes(32) |> Base.url_encode64(padding: false)
    change(quote, status: "sent", sent_at: now, accept_token: token)
  end

  def accept_changeset(quote) do
    change(quote,
      status: "accepted",
      accepted_at: DateTime.utc_now() |> DateTime.truncate(:second)
    )
  end

  defp maybe_generate_number(changeset) do
    if get_field(changeset, :number) do
      changeset
    else
      put_change(changeset, :number, "Q-#{:os.system_time(:millisecond)}")
    end
  end
end
