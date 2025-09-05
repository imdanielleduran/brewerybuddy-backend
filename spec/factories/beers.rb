FactoryBot.define do
  factory :beer do
    brewery { nil }
    name { "MyString" }
    style { "MyString" }
    abv { "9.99" }
    ibu { "9.99" }
    description { "MyText" }
    likes_count { 1 }
    favorites_count { 1 }
    ratings_count { 1 }
    comments_count { 1 }
  end
end
