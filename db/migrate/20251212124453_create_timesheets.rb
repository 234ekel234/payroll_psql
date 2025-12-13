class CreateTimesheets < ActiveRecord::Migration[8.1]
  def change
    create_table :timesheets do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :date
      t.datetime :clock_in
      t.datetime :clock_out
      t.integer :total_break_time
      t.integer :total_work_time
      t.integer :total_time
      t.integer :total_overtime
      t.string :abnormal_situation
      t.string :fname
      t.string :lname
      t.string :person_id

      t.timestamps
    end
  end
end
