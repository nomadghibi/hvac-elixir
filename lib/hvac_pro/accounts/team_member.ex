defmodule HvacPro.Accounts.TeamMember do
  use Ecto.Schema
  import Ecto.Changeset

  schema "team_members" do
    field :email, :string
    field :role, :string, default: "technician"  # admin | technician | dispatcher
    field :status, :string, default: "invited"   # invited | active | suspended
    field :invite_token, :string
    field :invite_sent_at, :utc_datetime

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :user, HvacPro.Accounts.User

    timestamps(type: :utc_datetime)
  end

  def invite_changeset(team_member, attrs) do
    team_member
    |> cast(attrs, [:email, :role, :owner_id])
    |> validate_required([:email, :role, :owner_id])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/)
    |> validate_inclusion(:role, ~w(admin technician dispatcher))
    |> unique_constraint([:email, :owner_id])
    |> put_change(:invite_token, :crypto.strong_rand_bytes(32) |> Base.url_encode64(padding: false))
    |> put_change(:invite_sent_at, DateTime.utc_now() |> DateTime.truncate(:second))
  end

  def accept_changeset(team_member, user) do
    team_member
    |> change(user_id: user.id, status: "active", invite_token: nil)
  end
end
