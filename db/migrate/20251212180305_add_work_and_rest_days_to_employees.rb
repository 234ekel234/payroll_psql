class AddWorkAndRestDaysToEmployees < ActiveRecord::Migration[8.1]
  def change
    add_column :employees, :work_days, :string, array: true, default: ["Mon","Tue","Wed","Thu","Fri"], null: false
    add_column :employees, :rest_days, :string, array: true, default: ["Sat","Sun"], null: false
  end
end
