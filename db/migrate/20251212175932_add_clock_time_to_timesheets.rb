class AddClockTimeToTimesheets < ActiveRecord::Migration[8.1]
  def change
    add_column :timesheets, :clock_time, :integer
  end
end
