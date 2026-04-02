defmodule HvacPro.Automation.WorkflowStep do
  use Ecto.Schema
  import Ecto.Changeset

  schema "ai_workflow_steps" do
    field :step_order, :integer
    field :delay_minutes, :integer, default: 0
    field :channel, :string, default: "sms"
    field :message_template, :string
    field :subject_template, :string  # for email steps
    field :condition, :map, default: %{}  # optional conditional logic

    belongs_to :workflow, HvacPro.Automation.Workflow

    timestamps(type: :utc_datetime)
  end

  def changeset(step, attrs) do
    step
    |> cast(attrs, [:step_order, :delay_minutes, :channel,
                    :message_template, :subject_template, :condition, :workflow_id])
    |> validate_required([:step_order, :message_template, :workflow_id])
    |> validate_inclusion(:channel, ~w(sms email))
    |> validate_number(:delay_minutes, greater_than_or_equal_to: 0)
  end
end
