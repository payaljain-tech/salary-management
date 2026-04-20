Salary Management System (Rails 7 + TDD)
----------------------------------------

Overview
=================
This project is a minimal yet production-ready Salary Management System built using Ruby on Rails 7, following a strict Test-Driven Development (TDD) approach.

It is designed for an organization with 10,000 employees, enabling an HR Manager to manage employee data and analyze salary insights 
efficiently.

Goals
=================
Build a fully functional Rails application (backend + UI)
Follow TDD (Red → Green → Refactor)
Demonstrate clean architecture & strong engineering fundamentals
Ensure high-quality, maintainable, and testable code
Optimize performance for large datasets (10k+ employees)


Setup Instructions
=======================
1. Clone Repository
git clone git@github.com:payaljain-tech/salary-management.git
cd salary_app
2. bundle install
3. Setup Database :
rails db:create
rails db:migrate
4. Seed Data (10,000 Employees)
rails db:seed
5. Run Server
rails s

Visit: http://localhost:3000

Running Tests:
=======================
bundle exec rspec