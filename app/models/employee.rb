class Employee < ApplicationRecord
  # Set a default person_id when creating a new employee
  before_create :set_default_person_id

  # Set default work_days and rest_days on new records
  after_initialize :set_default_days, if: :new_record?
  has_many :timesheets, dependent: :destroy
  private
  validates :person_id, presence: true, uniqueness: true

  def set_default_person_id
    self.person_id ||= "EMP#{SecureRandom.hex(4)}"
  end

  def set_default_days
    self.work_days ||= ["Mon","Tue","Wed","Thu","Fri"]
    self.rest_days ||= ["Sat","Sun"]
  end
  
end
