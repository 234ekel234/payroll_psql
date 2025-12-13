class TimesheetImporter
  require 'google/apis/sheets_v4'
  require 'googleauth'

  Sheets = Google::Apis::SheetsV4

  def initialize(sheet_id, range = 'Sheet1!A2:N')
    @sheet_id = sheet_id
    @range = range
    scopes = ['https://www.googleapis.com/auth/spreadsheets.readonly']

    authorizer = Google::Auth::ServiceAccountCredentials.make_creds(
      json_key_io: File.open(Rails.root.join('config/google_service.json')),
      scope: scopes
    )

    @service = Sheets::SheetsService.new
    @service.authorization = authorizer
  end

  # Convert HH:MM:SS string to total seconds
  def parse_hhmmss(value)
    return 0 if value.blank?
    h, m, s = value.split(":").map(&:to_i)
    h * 3600 + m * 60 + s
  end

  def import
    response = @service.get_spreadsheet_values(@sheet_id, @range)
    imported_count = 0

    response.values.each do |row|
      next if row.all?(&:blank?)

      person_id = row[0]
      date = Date.parse(row[3])
      clock_in_dt = DateTime.parse("#{row[3]} #{row[5]}")
      clock_out_dt = DateTime.parse("#{row[3]} #{row[6]}")

      # Prevent duplicates by person_id + date + clock_in
      existing = Timesheet.find_by(person_id: person_id, date: date, clock_in: clock_in_dt)
      next if existing

      employee = Employee.find_by(person_id: person_id)

      # Compute integer durations
      clock_time_seconds = ((clock_out_dt - clock_in_dt) * 24 * 60 * 60).to_i
      total_work_seconds  = parse_hhmmss(row[9])  # optional: if raw sheet provides
      total_time_seconds  = parse_hhmmss(row[10])
      total_overtime_seconds = parse_hhmmss(row[11])

      Timesheet.create!(
        employee: employee,
        person_id: person_id,
        fname: row[1],
        lname: row[2],
        date: date,
        timesheet: row[4],
        clock_in: clock_in_dt,
        clock_out: clock_out_dt,
        clock_time: clock_time_seconds,
        total_break_time: parse_hhmmss(row[8]),
        total_work_time: total_work_seconds,
        total_time: total_time_seconds,
        total_overtime: total_overtime_seconds,
        statistic_rule_mode: row[12],
        abnormal_situation: row[13]
      )

      imported_count += 1
    end

    imported_count
  end
end
