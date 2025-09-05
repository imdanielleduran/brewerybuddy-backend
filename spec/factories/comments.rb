FactoryBot.define do
  factory :comment do
    user { nil }
    target { nil }
    body { "MyText" }
  end
end
