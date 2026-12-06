Given("a society {string} with balance {string}") do |name, balance|
  Organization.create!(name: name, balance: balance.to_i)
end

Given("a member {string} of {string}") do |email, society|
  organization = Organization.find_by!(name: society)

  User.create!(
    organization: organization,
    name: email.split("@").first.capitalize,
    email: email,
    password: "password"
  )
end

Given("an officer {string} of {string}") do |email, society|
  organization = Organization.find_by!(name: society)

  User.create!(
    organization: organization,
    name: email.split("@").first.capitalize,
    email: email,
    password: "password",
    role: :officer
  )
end

Given("a submitted claim {string} for {string} by {string}") do |title, amount, email|
  user = User.find_by!(email: email)
  user.organization.claims.create!(user: user, title: title, amount: amount.to_i)
end

When("I am logged in as {string}") do |email|
  visit login_path
  fill_in "Email", with: email
  fill_in "Password", with: "password"
  click_button "Log in"
end

When("I submit a claim {string} for {string}") do |title, amount|
  visit new_claim_path
  fill_in "Title", with: title
  fill_in "Amount (HK$)", with: amount
  click_button "Submit claim"
end

When("I approve the claim {string}") do |title|
  visit claim_path(Claim.find_by!(title: title))
  click_button "Approve"
end

When("I reject the claim {string}") do |title|
  visit claim_path(Claim.find_by!(title: title))
  click_button "Reject"
end

When("I fill in the amount with {string}") do |amount|
  fill_in "Amount (HK$)", with: amount
end

When("I press {string}") do |button|
  click_button button
end

# Bypasses the interface on purpose: the server must still say no.
When("I directly request approval of the claim {string}") do |title|
  claim = Claim.find_by!(title: title)
  page.driver.submit :post, approve_claim_path(claim), {}
end

When("I visit the page for the claim {string}") do |title|
  visit claim_path(Claim.find_by!(title: title))
end

Then("I should see {string}") do |text|
  unless page.has_content?(text)
    raise "Expected the page to show #{text.inspect}.\n\nPage text:\n#{page.text}"
  end
end

Then("I should not see {string}") do |text|
  if page.has_content?(text)
    raise "Expected the page NOT to show #{text.inspect}.\n\nPage text:\n#{page.text}"
  end
end

Then("I should get a 404 page") do
  unless page.status_code == 404
    raise "Expected status 404, got #{page.status_code}.\n\nPage text:\n#{page.text}"
  end

  unless page.has_content?("Page not found")
    raise "Expected the 404 page, but it did not say \"Page not found\"."
  end
end
