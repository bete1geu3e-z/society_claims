if Organization.exists?
  puts "Demo data already exists, skipping seeds."
else
  music = Organization.create!(name: "Music Club", balance: 750)
  drama = Organization.create!(name: "Drama Society", balance: 100)

  mia = User.create!(organization: music, name: "Mia Chan",
                     email: "member@music.hk", password: "password")
  oscar = User.create!(organization: music, name: "Oscar Lee",
                       email: "officer@music.hk", password: "password", role: :officer)

  david = User.create!(organization: drama, name: "David Ho",
                       email: "member@drama.hk", password: "password")
  dana = User.create!(organization: drama, name: "Dana Fung",
                      email: "officer@drama.hk", password: "password", role: :officer)

  # The budget above already reflects the approved claims below.
  music.claims.create!(user: mia, title: "Sheet music printing", amount: 250, status: :approved)
  music.claims.create!(user: mia, title: "Concert poster printing", amount: 120)
  music.claims.create!(user: mia, title: "Team lunch after the concert", amount: 180, status: :revised)

  drama.claims.create!(user: david, title: "Props for the showcase", amount: 400, status: :approved)
end

puts "Seeded. Log in with officer@music.hk / password"
