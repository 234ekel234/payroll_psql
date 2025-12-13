class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :company
      t.string :name
      t.string :schedule
      t.string :status_of_employment
      t.boolean :landbank_atm
      t.decimal :basic_rate

      t.timestamps
    end
  end
end
