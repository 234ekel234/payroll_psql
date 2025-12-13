class AddPersonIdToEmployees < ActiveRecord::Migration[8.1]
  def change
    add_column :employees, :person_id, :string, default: -> { "EMP#{nextval('employees_id_seq')}" }
    add_index :employees, :person_id, unique: true
  end
end
