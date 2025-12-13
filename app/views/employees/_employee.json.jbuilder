json.extract! employee, :id, :company, :name, :schedule, :status_of_employment, :landbank_atm, :basic_rate, :allowance_per_day, :created_at, :updated_at
json.url employee_url(employee, format: :json)
