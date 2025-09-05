FactoryBot.define do
  factory :menu_item do
    menu { nil }
    beer { nil }
    name { "MyString" }
    description { "MyText" }
    price_cents { 1 }
    currency { "MyString" }
    size_ml { 1 }
    size_oz { 1 }
    available { false }
  end
end
