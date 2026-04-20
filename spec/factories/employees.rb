FactoryBot.define do
  factory :employee do
    first_name { "MyString" }
    last_name { "MyString" }
    job_title { "MyString" }
    country { "MyString" }
    salary { 1 }
  end
end
