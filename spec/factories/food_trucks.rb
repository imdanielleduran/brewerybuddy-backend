FactoryBot.define do
  factory :food_truck do
    owner { nil }
    name { "MyString" }
    about { "MyText" }
    likes_count { 1 }
    favorites_count { 1 }
    ratings_count { 1 }
    comments_count { 1 }
  end
end
