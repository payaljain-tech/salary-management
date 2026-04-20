class DashboardController < ApplicationController
  def index
    @stats = SalaryInsightsService.salary_by_country
  end
end
