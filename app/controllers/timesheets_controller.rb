class TimesheetsController < ApplicationController
  before_action :set_timesheet, only: %i[ show edit update destroy ]

  # GET /timesheets
  def index
    @timesheets = Timesheet.all
  end

  # GET /timesheets/1
  def show
  end

  # GET /timesheets/new
  def new
    @timesheet = Timesheet.new
  end

  # GET /timesheets/1/edit
  def edit
  end

  # POST /timesheets
  def create
    @timesheet = Timesheet.new(timesheet_params)

    respond_to do |format|
      if @timesheet.save
        format.html { redirect_to @timesheet, notice: "Timesheet was successfully created." }
        format.json { render :show, status: :created, location: @timesheet }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @timesheet.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /timesheets/1
  def update
    respond_to do |format|
      if @timesheet.update(timesheet_params)
        format.html { redirect_to @timesheet, notice: "Timesheet was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @timesheet }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @timesheet.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /timesheets/1
  def destroy
    @timesheet.destroy!

    respond_to do |format|
      format.html { redirect_to timesheets_path, notice: "Timesheet was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  # POST /timesheets/import_google
  def import_google
    sheet_url = params[:sheet_url] || "https://docs.google.com/spreadsheets/d/1dAGqoGo62KlxJpR3iS1p1_dvPFgCMqBozVdn2CY7vyQ/edit"
    sheet_id = sheet_url.match(/\/d\/(.+?)\//)[1]

    importer = TimesheetImporter.new(sheet_id)
    imported_count = importer.import

    redirect_to timesheets_path, notice: "Imported #{imported_count} timesheets successfully."
  rescue => e
    redirect_to timesheets_path, alert: "Import failed: #{e.message}"
  end

  private

    # Use callbacks to share common setup or constraints between actions.
    def set_timesheet
      @timesheet = Timesheet.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def timesheet_params
      params.require(:timesheet).permit(
        :employee_id, :date, :clock_in, :clock_out, :total_break_time,
        :total_work_time, :total_time, :total_overtime, :abnormal_situation,
        :name, :person_id, :timesheet, :statistic_rule_mode
      )
    end
end
