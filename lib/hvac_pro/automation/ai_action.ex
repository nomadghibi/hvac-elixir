defmodule HvacPro.Automation.AiAction do
  use Ecto.Schema
  import Ecto.Changeset

  schema "ai_actions" do
    field :action_type, :string
    # send_sms | send_email | create_task | triage_lead | cancel_workflow
    field :channel, :string
    field :entity_type, :string
    field :entity_id, :integer
    field :customer_id, :integer
    field :recipient_phone, :string
    field :recipient_email, :string
    field :message_content, :string
    field :status, :string, default: "pending"
    # pending | sent | delivered | failed | cancelled
    field :error_message, :string
    field :metadata, :map, default: %{}

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :workflow_run, HvacPro.Automation.WorkflowRun

    timestamps(type: :utc_datetime)
  end

  def changeset(action, attrs) do
    action
    |> cast(attrs, [:action_type, :channel, :entity_type, :entity_id, :customer_id,
                    :recipient_phone, :recipient_email, :message_content,
                    :status, :error_message, :metadata, :owner_id, :workflow_run_id])
    |> validate_required([:action_type, :status, :owner_id])
    |> validate_inclusion(:status, ~w(pending sent delivered failed cancelled))
  end
end
