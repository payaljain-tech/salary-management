require 'rails_helper'

RSpec.describe SalaryInsightsService do
  it "calculates average salary by country" do
    create(:employee, country: "India", salary: 100)
    create(:employee, country: "India", salary: 300)

    expect(SalaryInsightsService.avg_salary_by_country("India")).to eq(200)
  end
end
