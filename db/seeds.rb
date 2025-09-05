# Idempotent seeds: create-or-update, no hard deletes

# 1) Owner user
owner = User.find_or_initialize_by(email: "owner@example.com")
owner.name = "Brew Owner"
owner.password = "password123"
owner.password_confirmation = "password123"
owner.save!

# 2) Brewery
brewery = Brewery.find_or_initialize_by(name: "Sunshine Brewing Co.", owner: owner)
brewery.about = "Crafting bright and bold beers since 2025."
brewery.save!

# 3) Beers (use your enum keys exactly)
beers = [
  { name: "Hoppy Days",      style: :ipa_american,     abv: 6.5, ibu: 55, description: "Classic west-coast IPA." },
  { name: "Midnight Stout",  style: :imperial_stout,   abv: 9.0, ibu: 40, description: "Rich stout with chocolate notes." },
  { name: "Golden Glow",     style: :american_blonde_ale, abv: 5.2, ibu: 20, description: "Crisp and refreshing blonde ale." },
  { name: "Sour Patch",      style: :berliner_weisse,  abv: 4.0, ibu: 10, description: "Tart and tangy summer sour." }
]

beers.each do |attrs|
  rec = brewery.beers.find_or_initialize_by(name: attrs[:name])
  rec.assign_attributes(attrs) # will update if it already exists
  rec.save!
end

puts "Seeded: #{User.count} user(s), #{Brewery.count} brewery(ies), #{Beer.count} beer(s)."
