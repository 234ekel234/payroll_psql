# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_12_180305) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "employees", force: :cascade do |t|
    t.decimal "allowance_per_day"
    t.decimal "basic_rate"
    t.string "company"
    t.datetime "created_at", null: false
    t.boolean "landbank_atm"
    t.string "name"
    t.string "person_id"
    t.string "rest_days", default: ["Sat", "Sun"], null: false, array: true
    t.string "schedule"
    t.string "status_of_employment"
    t.datetime "updated_at", null: false
    t.string "work_days", default: ["Mon", "Tue", "Wed", "Thu", "Fri"], null: false, array: true
    t.index ["person_id"], name: "index_employees_on_person_id", unique: true
  end

  create_table "timesheets", force: :cascade do |t|
    t.string "abnormal_situation"
    t.datetime "clock_in"
    t.datetime "clock_out"
    t.integer "clock_time"
    t.datetime "created_at", null: false
    t.date "date"
    t.bigint "employee_id"
    t.string "fname"
    t.string "lname"
    t.string "person_id"
    t.string "statistic_rule_mode"
    t.string "timesheet"
    t.integer "total_break_time"
    t.integer "total_overtime"
    t.integer "total_time"
    t.integer "total_work_time"
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_timesheets_on_employee_id"
  end

  add_foreign_key "timesheets", "employees"
end
