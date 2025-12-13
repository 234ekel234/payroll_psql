class Timesheet < ApplicationRecord
  belongs_to :employee, optional: true
end
