FactoryBot.define do
  factory :event do
    eventable { nil }
    title { "MyString" }
    description { "MyText" }
    starts_at { "2025-09-04 20:40:57" }
    ends_at { "2025-09-04 20:40:57" }
    external_source { "MyString" }
    external_id { "MyString" }
    url { "MyString" }
  end
end
