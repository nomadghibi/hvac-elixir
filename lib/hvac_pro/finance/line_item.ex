defmodule HvacPro.Finance.LineItem do
  use Ecto.Schema
  import Ecto.Changeset

  schema "line_items" do
    field :entity_type, :string   # quote | invoice
    field :entity_id, :integer
    field :description, :string
    field :quantity, :decimal, precision: 10, scale: 2, default: "1.0"
    field :unit_price, :decimal, precision: 10, scale: 2
    field :total, :decimal, precision: 10, scale: 2
    field :sort_order, :integer, default: 0
    field :item_type, :string, default: "service"  # service | part | labor | fee

    belongs_to :owner, HvacPro.Accounts.User

    timestamps(type: :utc_datetime)
  end

  def changeset(line_item, attrs) do
    line_item
    |> cast(attrs, [:entity_type, :entity_id, :description, :quantity,
                    :unit_price, :total, :sort_order, :item_type, :owner_id])
    |> validate_required([:entity_type, :entity_id, :description, :quantity, :unit_price, :owner_id])
    |> compute_total()
  end

  defp compute_total(changeset) do
    qty = get_field(changeset, :quantity)
    price = get_field(changeset, :unit_price)
    if qty && price do
      put_change(changeset, :total, Decimal.mult(qty, price))
    else
      changeset
    end
  end
end
