json.extract! timesheet, :id, : employee_id, : date, : clock_in, : clock_out, : total_break_time, : total_work_time, : total_time, : total_overtime, : abnormal_situation, : fname, : lname, : person_id, :created_at, :updated_at
json.url timesheet_url(timesheet, format: :json)
