class TimesheetsController < ApplicationController
  before_action :set_timesheet, only: %i[ show edit update destroy ]
  before_action :set_employee, only: %i[ index new create import_google ]

  # GET /timesheets or /employees/:employee_id/timesheets
  def index
    @timesheets = @employee ? @employee.timesheets : Timesheet.all
  end

  # GET /timesheets/1
  def show
  end

  # GET /timesheets/new or /employees/:employee_id/timesheets/new
  def new
    @timesheet = @employee ? @employee.timesheets.new : Timesheet.new
  end

  # GET /timesheets/1/edit
  def edit
  end

  # POST /timesheets or /employees/:employee_id/timesheets
  def create
    @timesheet = @employee ? @employee.timesheets.new(timesheet_params) : Timesheet.new(timesheet_params)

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

  # POST /timesheets/import_google or /employees/:employee_id/timesheets/import_google
  def import_google
    sheet_url = params[:sheet_url] || "https://docs.google.com/spreadsheets/d/1dAGqoGo62KlxJpR3iS1p1_dvPFgCMqBozVdn2CY7vyQ/edit"
    sheet_id = sheet_url.match(/\/d\/(.+?)\//)[1]

    imported_count = if @employee
                       TimesheetImporter.new(sheet_id, @employee).import
                     else
                       TimesheetImporter.new(sheet_id).import
                     end

    redirect_to (@employee ? employee_timesheets_path(@employee) : timesheets_path),
                notice: "Imported #{imported_count} timesheets successfully."
  rescue => e
    redirect_to (@employee ? employee_timesheets_path(@employee) : timesheets_path),
                alert: "Import failed: #{e.message}"
  end

  private

    # Find timesheet by ID
    def set_timesheet
      @timesheet = Timesheet.find(params[:id])
    end

    # Find employee if nested route
    def set_employee
      @employee = Employee.find(params[:employee_id]) if params[:employee_id]
    end

    # Strong parameters
    def timesheet_params
      params.require(:timesheet).permit(
        :employee_id, :date, :clock_in, :clock_out, :total_break_time,
        :total_work_time, :total_time, :total_overtime, :abnormal_situation,
        :fname, :lname, :person_id, :timesheet, :statistic_rule_mode
      )
    end
end
