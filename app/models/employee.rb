class Employee < ApplicationRecord
  validates :first_name, :last_name, :job_title, :country, :salary, presence: true

  scope :by_country, ->(country) { where(country: country) }
  JOB_TITLES = ["Engineer", "Manager", "HR"].freeze
end
