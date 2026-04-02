defmodule HvacPro.Customers do
  @moduledoc "CRM — customers and leads."
  import Ecto.Query
  alias HvacPro.Repo
  alias HvacPro.Customers.{Customer, Lead}

  ## Customers

  def list_customers(owner_id, opts \\ []) do
    search = opts[:search]
    status = opts[:status]

    from(c in Customer,
      where: c.owner_id == ^owner_id and is_nil(c.deleted_at),
      order_by: [asc: c.name]
    )
    |> then(fn q ->
      if search && search != "" do
        term = "%#{search}%"
        where(q, [c], ilike(c.name, ^term) or ilike(c.email, ^term) or ilike(c.phone, ^term))
      else
        q
      end
    end)
    |> then(fn q ->
      if status, do: where(q, [c], c.type == ^status), else: q
    end)
    |> Repo.all()
  end

  def get_customer!(id, owner_id) do
    from(c in Customer, where: c.id == ^id and c.owner_id == ^owner_id)
    |> Repo.one!()
  end

  def get_customer(id, owner_id) do
    from(c in Customer, where: c.id == ^id and c.owner_id == ^owner_id)
    |> Repo.one()
  end

  def create_customer(attrs) do
    %Customer{}
    |> Customer.changeset(attrs)
    |> Repo.insert()
    |> tap_ok(&broadcast_customer_event(:created, &1))
  end

  def update_customer(customer, attrs) do
    customer
    |> Customer.changeset(attrs)
    |> Repo.update()
    |> tap_ok(&broadcast_customer_event(:updated, &1))
  end

  def delete_customer(customer) do
    customer
    |> Customer.soft_delete_changeset()
    |> Repo.update()
  end

  def count_customers(owner_id) do
    from(c in Customer, where: c.owner_id == ^owner_id and is_nil(c.deleted_at), select: count())
    |> Repo.one()
  end

  ## Leads

  def list_leads(owner_id, opts \\ []) do
    status = opts[:status]

    from(l in Lead, where: l.owner_id == ^owner_id, order_by: [desc: l.inserted_at])
    |> then(fn q ->
      if status, do: where(q, [l], l.status == ^status), else: q
    end)
    |> Repo.all()
  end

  def get_lead!(id, owner_id) do
    from(l in Lead, where: l.id == ^id and l.owner_id == ^owner_id)
    |> Repo.one!()
  end

  def create_lead(attrs) do
    %Lead{}
    |> Lead.changeset(attrs)
    |> Repo.insert()
    |> tap_ok(&broadcast_lead_event(:created, &1))
  end

  def update_lead(lead, attrs) do
    lead
    |> Lead.changeset(attrs)
    |> Repo.update()
  end

  def triage_lead(lead, attrs) do
    lead
    |> Lead.triage_changeset(attrs)
    |> Repo.update()
  end

  def convert_lead_to_customer(lead, customer_attrs) do
    Repo.transaction(fn ->
      {:ok, customer} = create_customer(Map.put(customer_attrs, :owner_id, lead.owner_id))
      {:ok, lead} = update_lead(lead, %{status: "converted", converted_customer_id: customer.id})
      {customer, lead}
    end)
  end

  def count_leads(owner_id) do
    from(l in Lead, where: l.owner_id == ^owner_id, select: count())
    |> Repo.one()
  end

  ## PubSub

  defp broadcast_customer_event(event, customer) do
    Phoenix.PubSub.broadcast(
      HvacPro.PubSub,
      "owner:#{customer.owner_id}:customers",
      {:customer, event, customer}
    )
  end

  defp broadcast_lead_event(event, lead) do
    Phoenix.PubSub.broadcast(
      HvacPro.PubSub,
      "owner:#{lead.owner_id}:leads",
      {:lead, event, lead}
    )
  end

  defp tap_ok({:ok, value} = result, fun) do
    fun.(value)
    result
  end
  defp tap_ok(result, _fun), do: result
end
