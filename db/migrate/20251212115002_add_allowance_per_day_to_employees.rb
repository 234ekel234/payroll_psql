class AddAllowancePerDayToEmployees < ActiveRecord::Migration[8.1]
  def change
    add_column :employees, :allowance_per_day, :decimal
  end
end
