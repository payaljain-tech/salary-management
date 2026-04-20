class SalaryInsightsService
  def self.avg_salary_by_country(country)
    Employee.where(country: country).average(:salary).to_f
  end

  def self.salary_by_country
    Employee
      .select("country, AVG(salary) as avg_salary, MIN(salary) as min_salary, MAX(salary) as max_salary")
      .group(:country)
  end

  def self.avg_salary_by_role(country)
    Employee.where(country: country).group(:job_title).average(:salary)
  end
end
