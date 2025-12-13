module Api
  module V1
    class TimesheetsController < ApplicationController
      # POST /api/v1/timesheets/import_google
      def import_google
        sheet_url = params[:sheet_url]

        unless sheet_url.present?
          render json: { status: "error", message: "sheet_url param is required" }, status: :bad_request
          return
        end

        begin
          importer = TimesheetImporter.new(sheet_url)
          count = importer.import

          render json: { status: "success", imported_rows: count }
        rescue => e
          render json: { status: "error", message: e.message }, status: :internal_server_error
        end
      end
    end
  end
end
