class EmployeesController < ApplicationController

  def index
    render json: Employee.all
  end

  def show
    render json: Employee.find(params[:id])
  end

  def create
    employee = Employee.create!(employee_params)
    render json: employee, status: :created
  end

  def update
    employee = Employee.find_by(params[:id])
    employee.update!(employee_params)
    render json: employee
  end

  def destroy
    Employee.find(params[:id]).destroy
    head :no_content
  end

  private

  def employee_params
    params.require(:employee).permit(:first_name, :last_name, :job_title, :country, :salary)
  end

end
