class AddTimesheetAndStatisticModeToTimesheets < ActiveRecord::Migration[8.1]
  def change
    add_column :timesheets, :timesheet, :string
    add_column :timesheets, :statistic_rule_mode, :string
  end
end
