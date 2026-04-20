class EmployeesController < ApplicationController
  before_action :set_employee, only: [:show, :update, :destroy]

  def index
    render json: Employee.all
  end

  def show
    render json: @employee
  end

  def create
    employee = Employee.create!(employee_params)
    render json: employee, status: :created
  end

  def update
    @employee.update!(employee_params)
    render json: employee
  end

  def destroy
    @employee.destroy
    head :no_content
  end

  private

  def employee_params
    params.require(:employee).permit(:first_name, :last_name, :job_title, :country, :salary)
  end

  def set_employee
  	@employee = Employee.find_by(params[:id])
  end
end
