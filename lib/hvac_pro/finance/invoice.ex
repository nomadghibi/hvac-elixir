defmodule HvacPro.Finance.Invoice do
  use Ecto.Schema
  import Ecto.Changeset

  schema "invoices" do
    field :number, :string
    field :status, :string, default: "draft"
    # draft | sent | viewed | partial | paid | overdue | cancelled
    field :subtotal, :decimal, precision: 10, scale: 2
    field :tax_rate, :decimal, precision: 5, scale: 4, default: "0.0"
    field :tax_amount, :decimal, precision: 10, scale: 2, default: "0.0"
    field :discount_amount, :decimal, precision: 10, scale: 2, default: "0.0"
    field :total, :decimal, precision: 10, scale: 2
    field :amount_paid, :decimal, precision: 10, scale: 2, default: "0.0"
    field :due_date, :date
    field :notes, :string
    field :terms, :string
    field :sent_at, :utc_datetime
    field :paid_at, :utc_datetime
    field :pay_token, :string
    field :stripe_payment_intent_id, :string
    field :idempotency_key, :string
    field :pdf_url, :string
    field :deleted_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :customer, HvacPro.Customers.Customer
    belongs_to :job, HvacPro.Operations.Job
    belongs_to :quote, HvacPro.Finance.Quote
    has_many :line_items, HvacPro.Finance.LineItem, where: [entity_type: "invoice"]
    has_many :payments, HvacPro.Finance.Payment

    timestamps(type: :utc_datetime)
  end

  def changeset(invoice, attrs) do
    invoice
    |> cast(attrs, [:status, :subtotal, :tax_rate, :tax_amount, :discount_amount,
                    :total, :amount_paid, :due_date, :notes, :terms,
                    :owner_id, :customer_id, :job_id, :quote_id])
    |> validate_required([:owner_id, :customer_id])
    |> validate_inclusion(:status, ~w(draft sent viewed partial paid overdue cancelled))
    |> maybe_generate_number()
    |> maybe_generate_idempotency_key()
  end

  def send_changeset(invoice) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)
    token = :crypto.strong_rand_bytes(32) |> Base.url_encode64(padding: false)
    change(invoice, status: "sent", sent_at: now, pay_token: token)
  end

  def paid_changeset(invoice) do
    change(invoice,
      status: "paid",
      paid_at: DateTime.utc_now() |> DateTime.truncate(:second)
    )
  end

  def days_overdue(%__MODULE__{due_date: due_date}) when not is_nil(due_date) do
    Date.diff(Date.utc_today(), due_date) |> max(0)
  end
  def days_overdue(_), do: 0

  defp maybe_generate_number(changeset) do
    if get_field(changeset, :number) do
      changeset
    else
      put_change(changeset, :number, "INV-#{:os.system_time(:millisecond)}")
    end
  end

  defp maybe_generate_idempotency_key(changeset) do
    if get_field(changeset, :idempotency_key) do
      changeset
    else
      put_change(changeset, :idempotency_key,
        :crypto.strong_rand_bytes(16) |> Base.hex_encode32(case: :lower))
    end
  end
end
