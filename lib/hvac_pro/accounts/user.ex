defmodule HvacPro.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :email, :string
    field :password, :string, virtual: true, redact: true
    field :hashed_password, :string, redact: true
    field :confirmed_at, :utc_datetime
    field :name, :string
    field :company_name, :string
    field :phone, :string
    field :role, :string, default: "owner"  # owner | admin | technician
    # For team members — points to owner's user_id
    field :owner_id, :integer
    field :google_id, :string
    field :avatar_url, :string
    # MFA
    field :mfa_enabled, :boolean, default: false
    field :mfa_secret, :string, redact: true
    field :mfa_backup_codes, {:array, :string}, redact: true, default: []
    # Subscription
    field :stripe_customer_id, :string
    field :subscription_status, :string, default: "trial"
    field :subscription_plan, :string
    field :trial_ends_at, :utc_datetime
    field :subscription_ends_at, :utc_datetime
    # Settings
    field :timezone, :string, default: "America/New_York"
    field :quiet_hours_start, :string
    field :quiet_hours_end, :string
    field :business_hours, :map, default: %{}
    field :notification_preferences, :map, default: %{}

    has_many :customers, HvacPro.Customers.Customer, foreign_key: :owner_id
    has_many :leads, HvacPro.Customers.Lead, foreign_key: :owner_id
    has_many :jobs, HvacPro.Operations.Job, foreign_key: :owner_id
    has_many :technicians, HvacPro.Operations.Technician, foreign_key: :owner_id
    has_many :team_members, HvacPro.Accounts.TeamMember, foreign_key: :owner_id

    timestamps(type: :utc_datetime)
  end

  def registration_changeset(user, attrs, opts \\ []) do
    user
    |> cast(attrs, [:email, :password, :name, :company_name, :phone])
    |> validate_required([:email, :password])
    |> validate_email(opts)
    |> validate_password(opts)
  end

  def google_registration_changeset(user, attrs) do
    user
    |> cast(attrs, [:email, :name, :google_id, :avatar_url])
    |> validate_required([:email, :google_id])
    |> validate_email([])
    |> put_change(:confirmed_at, DateTime.utc_now() |> DateTime.truncate(:second))
  end

  def profile_changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :company_name, :phone, :timezone, :quiet_hours_start, :quiet_hours_end])
    |> validate_required([:name])
  end

  def email_changeset(user, attrs, opts \\ []) do
    user
    |> cast(attrs, [:email])
    |> validate_email(opts)
    |> case do
      %{changes: %{email: _}} = changeset -> changeset
      %{} = changeset -> add_error(changeset, :email, "did not change")
    end
  end

  def password_changeset(user, attrs, opts \\ []) do
    user
    |> cast(attrs, [:password])
    |> validate_confirmation(:password, message: "does not match password")
    |> validate_password(opts)
  end

  def confirm_changeset(user) do
    now = DateTime.utc_now() |> DateTime.truncate(:second)
    change(user, confirmed_at: now)
  end

  def mfa_changeset(user, attrs) do
    user
    |> cast(attrs, [:mfa_enabled, :mfa_secret, :mfa_backup_codes])
  end

  def subscription_changeset(user, attrs) do
    user
    |> cast(attrs, [:stripe_customer_id, :subscription_status, :subscription_plan, :trial_ends_at, :subscription_ends_at])
  end

  def valid_password?(%__MODULE__{hashed_password: hashed_password}, password)
      when is_binary(hashed_password) and byte_size(password) > 0 do
    Bcrypt.verify_pass(password, hashed_password)
  end

  def valid_password?(_, _), do: Bcrypt.no_user_verify() && false

  defp validate_email(changeset, opts) do
    changeset
    |> validate_required([:email])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, message: "must have the @ sign and no spaces")
    |> validate_length(:email, max: 160)
    |> maybe_validate_unique_email(opts)
  end

  defp validate_password(changeset, opts) do
    changeset
    |> validate_required([:password])
    |> validate_length(:password, min: 8, max: 72)
    |> maybe_hash_password(opts)
  end

  defp maybe_hash_password(changeset, opts) do
    hash_password? = Keyword.get(opts, :hash_password, true)
    password = get_change(changeset, :password)

    if hash_password? && password && changeset.valid? do
      changeset
      |> validate_length(:password, max: 72, count: :bytes)
      |> put_change(:hashed_password, Bcrypt.hash_pwd_salt(password))
      |> delete_change(:password)
    else
      changeset
    end
  end

  defp maybe_validate_unique_email(changeset, opts) do
    if Keyword.get(opts, :validate_email, true) do
      changeset
      |> unsafe_validate_unique(:email, HvacPro.Repo)
      |> unique_constraint(:email)
    else
      changeset
    end
  end
end
