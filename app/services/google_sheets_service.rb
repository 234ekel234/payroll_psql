# app/services/google_sheets_service.rb
require 'google_drive'

class GoogleSheetsService
  def initialize(sheet_url:)
    @sheet_url = sheet_url
    credentials_path = Rails.root.join("config/google_service.json")
    @session = GoogleDrive::Session.from_service_account_key(credentials_path)
  end

  # Returns array of rows (each row is an array of cell values)
  def fetch_rows
    spreadsheet = @session.spreadsheet_by_url(@sheet_url)
    worksheet = spreadsheet.worksheets.first
    rows = []

    (2..worksheet.num_rows).each do |i|  # skip header
      rows << worksheet.row(i)
    end

    rows
  end
end
