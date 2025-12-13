class MakeEmployeeOptionalOnTimesheets < ActiveRecord::Migration[8.1]
  def change
    change_column_null :timesheets, :employee_id, true
  end
end
