defmodule HvacPro.Accounts do
  @moduledoc """
  Authentication, users, team management, and session handling.
  """
  import Ecto.Query
  alias HvacPro.Repo
  alias HvacPro.Accounts.{User, UserToken, TeamMember}

  ## User registration & lookup

  def get_user!(id), do: Repo.get!(User, id)
  def get_user(id), do: Repo.get(User, id)

  def get_user_by_email(email) when is_binary(email) do
    Repo.get_by(User, email: String.downcase(email))
  end

  def get_user_by_email_and_password(email, password)
      when is_binary(email) and is_binary(password) do
    user = get_user_by_email(email)
    if User.valid_password?(user, password), do: user
  end

  def get_user_by_google_id(google_id) do
    Repo.get_by(User, google_id: google_id)
  end

  def register_user(attrs) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  def register_google_user(attrs) do
    %User{}
    |> User.google_registration_changeset(attrs)
    |> Repo.insert()
  end

  def update_user_profile(user, attrs) do
    user
    |> User.profile_changeset(attrs)
    |> Repo.update()
  end

  def update_user_email(user, attrs, opts \\ []) do
    user
    |> User.email_changeset(attrs, opts)
    |> Repo.update()
  end

  def update_user_password(user, attrs, opts \\ []) do
    user
    |> User.password_changeset(attrs, opts)
    |> Repo.update()
  end

  def update_user_subscription(user, attrs) do
    user
    |> User.subscription_changeset(attrs)
    |> Repo.update()
  end

  def confirm_user(user) do
    user
    |> User.confirm_changeset()
    |> Repo.update()
  end

  ## Effective owner ID (team member → owner)

  def effective_owner_id(%User{role: "owner"} = user), do: user.id
  def effective_owner_id(%User{owner_id: owner_id}) when not is_nil(owner_id), do: owner_id
  def effective_owner_id(%User{id: id}), do: id

  ## Sessions

  def generate_user_session_token(user) do
    {token, user_token} = UserToken.build_session_token(user)
    Repo.insert!(user_token)
    token
  end

  def get_user_by_session_token(token) do
    {:ok, query} = UserToken.verify_session_token_query(token)
    Repo.one(query)
  end

  def delete_user_session_token(token) do
    Repo.delete_all(UserToken.token_and_context_query(token, "session"))
    :ok
  end

  ## Email confirmation tokens

  def deliver_user_confirmation_instructions(user, confirmation_url_fun) do
    {encoded_token, user_token} = UserToken.build_email_token(user, "confirm")
    Repo.insert!(user_token)

    HvacPro.Notifications.Email.deliver_confirmation_instructions(
      user,
      confirmation_url_fun.(encoded_token)
    )
  end

  def confirm_user_by_token(token) do
    with {:ok, query} <- UserToken.verify_email_token_query(token, "confirm"),
         %User{} = user <- Repo.one(query),
         {:ok, %{user: user}} <- Repo.transaction(confirm_user_multi(user)) do
      {:ok, user}
    else
      _ -> :error
    end
  end

  defp confirm_user_multi(user) do
    Ecto.Multi.new()
    |> Ecto.Multi.update(:user, User.confirm_changeset(user))
    |> Ecto.Multi.delete_all(:tokens, UserToken.user_and_contexts_query(user, ["confirm"]))
  end

  ## Password reset

  def deliver_user_reset_password_instructions(user, reset_url_fun) do
    {encoded_token, user_token} = UserToken.build_email_token(user, "reset_password")
    Repo.insert!(user_token)

    HvacPro.Notifications.Email.deliver_reset_password_instructions(
      user,
      reset_url_fun.(encoded_token)
    )
  end

  def get_user_by_reset_password_token(token) do
    with {:ok, query} <- UserToken.verify_email_token_query(token, "reset_password"),
         %User{} = user <- Repo.one(query) do
      user
    else
      _ -> nil
    end
  end

  def reset_user_password(user, attrs) do
    Ecto.Multi.new()
    |> Ecto.Multi.update(:user, User.password_changeset(user, attrs))
    |> Ecto.Multi.delete_all(:tokens, UserToken.user_and_contexts_query(user, :all))
    |> Repo.transaction()
    |> case do
      {:ok, %{user: user}} -> {:ok, user}
      {:error, :user, changeset, _} -> {:error, changeset}
    end
  end

  ## Team members

  def list_team_members(owner_id) do
    from(t in TeamMember, where: t.owner_id == ^owner_id, preload: [:user])
    |> Repo.all()
  end

  def invite_team_member(attrs) do
    %TeamMember{}
    |> TeamMember.invite_changeset(attrs)
    |> Repo.insert()
  end

  def get_team_member_by_invite_token(token) do
    Repo.get_by(TeamMember, invite_token: token)
  end

  def accept_team_invite(team_member, user) do
    team_member
    |> TeamMember.accept_changeset(user)
    |> Repo.update()
  end

  def remove_team_member(id, owner_id) do
    from(t in TeamMember, where: t.id == ^id and t.owner_id == ^owner_id)
    |> Repo.delete_all()
  end
end
