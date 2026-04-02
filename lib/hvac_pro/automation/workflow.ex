defmodule HvacPro.Automation.Workflow do
  use Ecto.Schema
  import Ecto.Changeset

  schema "ai_workflows" do
    field :name, :string
    field :description, :string
    field :trigger_event, :string
    # job.created | job.status_changed | lead.created | invoice.overdue
    # invoice.paid | quote.sent | membership.expiring
    field :stop_event, :string
    field :channel, :string, default: "sms"  # sms | email | both
    field :enabled, :boolean, default: false
    field :test_mode, :boolean, default: false
    field :quiet_hours_enabled, :boolean, default: true
    field :max_messages_per_customer, :integer, default: 3
    field :filter_conditions, :map, default: %{}

    belongs_to :owner, HvacPro.Accounts.User
    has_many :steps, HvacPro.Automation.WorkflowStep
    has_many :runs, HvacPro.Automation.WorkflowRun

    timestamps(type: :utc_datetime)
  end

  def changeset(workflow, attrs) do
    workflow
    |> cast(attrs, [:name, :description, :trigger_event, :stop_event, :channel,
                    :enabled, :test_mode, :quiet_hours_enabled,
                    :max_messages_per_customer, :filter_conditions, :owner_id])
    |> validate_required([:name, :trigger_event, :owner_id])
    |> validate_inclusion(:channel, ~w(sms email both))
  end
end
