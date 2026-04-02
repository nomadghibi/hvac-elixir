defmodule HvacPro.Operations.Job do
  use Ecto.Schema
  import Ecto.Changeset

  schema "jobs" do
    field :title, :string
    field :description, :string
    field :status, :string, default: "scheduled"
    # scheduled | in_progress | completed | cancelled | on_hold
    field :type, :string, default: "service"
    # service | installation | maintenance | inspection | emergency
    field :priority, :string, default: "normal"  # low | normal | high | urgent
    field :scheduled_date, :date
    field :scheduled_time, :time
    field :estimated_duration, :integer  # minutes
    field :actual_start, :utc_datetime
    field :actual_end, :utc_datetime
    field :address, :string
    field :city, :string
    field :state, :string
    field :zip, :string
    field :lat, :float
    field :lng, :float
    field :notes, :string
    field :internal_notes, :string
    field :tags, {:array, :string}, default: []
    field :invoice_id, :integer
    field :quote_id, :integer
    field :deleted_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :customer, HvacPro.Customers.Customer
    belongs_to :technician, HvacPro.Operations.Technician
    has_many :time_entries, HvacPro.Operations.TimeEntry
    has_many :job_equipment, HvacPro.Operations.JobEquipment

    timestamps(type: :utc_datetime)
  end

  def changeset(job, attrs) do
    job
    |> cast(attrs, [:title, :description, :status, :type, :priority,
                    :scheduled_date, :scheduled_time, :estimated_duration,
                    :actual_start, :actual_end, :address, :city, :state, :zip,
                    :lat, :lng, :notes, :internal_notes, :tags,
                    :owner_id, :customer_id, :technician_id, :invoice_id, :quote_id])
    |> validate_required([:owner_id, :customer_id, :status])
    |> validate_inclusion(:status, ~w(scheduled in_progress completed cancelled on_hold))
    |> validate_inclusion(:type, ~w(service installation maintenance inspection emergency))
    |> validate_inclusion(:priority, ~w(low normal high urgent))
  end

  def status_changeset(job, new_status) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)

    job
    |> change(status: new_status)
    |> then(fn cs ->
      case new_status do
        "in_progress" -> put_change(cs, :actual_start, now)
        "completed" -> put_change(cs, :actual_end, now)
        _ -> cs
      end
    end)
  end

  def soft_delete_changeset(job) do
    change(job, deleted_at: DateTime.utc_now() |> DateTime.truncate(:second))
  end
end
