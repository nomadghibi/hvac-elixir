defmodule HvacPro.Automation.WorkflowRun do
  use Ecto.Schema
  import Ecto.Changeset

  schema "ai_workflow_runs" do
    field :status, :string, default: "running"
    # running | completed | stopped | failed
    field :entity_type, :string  # job | lead | invoice | quote | membership
    field :entity_id, :integer
    field :current_step, :integer, default: 0
    field :trigger_event_id, :string
    field :stopped_reason, :string

    belongs_to :owner, HvacPro.Accounts.User
    belongs_to :workflow, HvacPro.Automation.Workflow
    has_many :actions, HvacPro.Automation.AiAction

    timestamps(type: :utc_datetime)
  end

  def changeset(run, attrs) do
    run
    |> cast(attrs, [:status, :entity_type, :entity_id, :current_step,
                    :trigger_event_id, :stopped_reason, :owner_id, :workflow_id])
    |> validate_required([:entity_type, :entity_id, :owner_id, :workflow_id])
    |> validate_inclusion(:status, ~w(running completed stopped failed))
  end
end
