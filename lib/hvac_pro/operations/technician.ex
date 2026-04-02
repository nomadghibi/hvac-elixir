defmodule HvacPro.Operations.Technician do
  use Ecto.Schema
  import Ecto.Changeset

  schema "technicians" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :status, :string, default: "active"  # active | inactive | on_leave
    field :color, :string  # hex color for dispatch board
    field :avatar_url, :string
    field :skills, {:array, :string}, default: []
    field :certifications, {:array, :string}, default: []
    field :hourly_rate, :decimal, precision: 10, scale: 2
    # GPS / Dispatch
    field :last_lat, :float
    field :last_lng, :float
    field :last_location_at, :utc_datetime
    field :is_online, :boolean, default: false

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :user, HvacPro.Accounts.User  # linked user account (optional)
    has_many :jobs, HvacPro.Operations.Job
    has_many :licenses, HvacPro.Operations.TechnicianLicense

    timestamps(type: :utc_datetime)
  end

  def changeset(technician, attrs) do
    technician
    |> cast(attrs, [:name, :email, :phone, :status, :color, :avatar_url,
                    :skills, :certifications, :hourly_rate, :owner_id, :user_id])
    |> validate_required([:name, :owner_id])
    |> validate_inclusion(:status, ~w(active inactive on_leave))
  end

  def location_changeset(technician, lat, lng) do
    change(technician,
      last_lat: lat,
      last_lng: lng,
      last_location_at: DateTime.utc_now() |> DateTime.truncate(:second),
      is_online: true
    )
  end
end
