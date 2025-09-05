FactoryBot.define do
  factory :rating do
    user { nil }
    target { nil }
    score { 1 }
    body { "MyText" }
  end
end
