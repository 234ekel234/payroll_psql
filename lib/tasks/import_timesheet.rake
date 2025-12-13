namespace :timesheet do
  desc "Import Timesheet from Excel file"
  task import: :environment do
    require 'roo'

    file_path = Rails.root.join("lib/assets/timesheet.xlsx")
    xlsx = Roo::Excelx.new(file_path)

    header = xlsx.row(1) # assumes first row has column names

    (2..xlsx.last_row).each do |i|
      row = xlsx.row(i)

      # Adjust indexes according to your sheet columns
      Timesheet.create!(
        employee_id: row[0],
        date: Date.parse(row[1]),
        clock_in: DateTime.parse(row[2]),
        clock_out: DateTime.parse(row[3]),
        total_break_time: row[4].to_i,
        total_work_time: row[5].to_i,
        total_time: row[6].to_i,
        total_overtime: row[7].to_i,
        abnormal_situation: row[8],
        fname: row[9],
        lname: row[10],
        person_id: row[11]
      )
    end

    puts "Imported #{xlsx.last_row - 1} rows into Timesheet!"
  end
end
