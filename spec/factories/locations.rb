FactoryBot.define do
  factory :location do
    locatable { nil }
    street { "MyString" }
    city { "MyString" }
    region { "MyString" }
    postal_code { "MyString" }
    lat { "9.99" }
    lng { "9.99" }
    starts_at { "2025-09-04 20:39:32" }
    ends_at { "2025-09-04 20:39:32" }
  end
end
