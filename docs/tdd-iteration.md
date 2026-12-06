# One TDD/BDD iteration

This document is the evidence the project brief asks for: **one user story
connected to tests and implementation**. Replace the commit links with your own
before submitting.

## 1. The story

> As an officer,
> I want to approve a claim,
> so that the society budget is reduced exactly once.

Acceptance criteria:

- Given a submitted claim of HK$250 and a budget of HK$1,000,
  when an officer approves it,
  then the claim is approved and the budget becomes HK$750.
- Given the same claim is already approved,
  when anyone approves it again,
  then the action is refused and the budget does not change.

## 2. The acceptance test (written first)

`features/review_claim.feature`:

```gherkin
Scenario: Approve a claim
  Given a submitted claim "Sheet music" for "250" by "mia@music.hk"
  When I am logged in as "oscar@music.hk"
  And I approve the claim "Sheet music"
  Then I should see "Claim approved"
  And I should see "HK$750"
```

At this point the step fails: the claim page has no **Approve** button and
`Claim#approve!` does not exist. That is the red state.

## 3. The unit test (red)

`spec/models/claim_spec.rb`:

```ruby
it "approves the claim and reduces the budget" do
  claim = build_claim
  claim.save!

  expect(claim.approve!(officer)).to eq(:ok)
  expect(claim.reload.status).to eq("approved")
  expect(organization.reload.balance).to eq(750)
end

it "refuses a second approval" do
  claim = build_claim
  claim.save!
  claim.approve!(officer)

  expect(claim.approve!(officer)).to eq(:already_decided)
  expect(organization.reload.balance).to eq(750)
end
```

## 4. The implementation (green)

`app/models/claim.rb`:

```ruby
def approve!(by_user)
  return :already_decided unless submitted? || revised?
  return :self_approval if user_id == by_user.id
  return :not_enough_budget if organization.balance < amount

  transaction do
    organization.update!(balance: organization.balance - amount)
    update!(status: :approved)
  end

  :ok
end
```

and the controller turns the symbol into a message:

```ruby
def approve
  case @claim.approve!(current_user)
  when :ok
    redirect_to @claim, notice: "Claim approved."
  when :self_approval
    redirect_to @claim, alert: "You cannot approve your own claim."
  when :not_enough_budget
    redirect_to @claim, alert: "The society does not have enough budget."
  else
    redirect_to @claim, alert: "This claim has already been decided."
  end
end
```

## 5. The refactor

- `amount` and `balance` are whole dollars (integers), so there is no cents
  conversion and no float rounding.
- Error messages are readable through `config/locales/en.yml`
  ("Amount must be greater than 0").
- The controller only translates the model's return value into a flash message.

## 6. Evidence

```bash
git log --oneline --all
bundle exec rspec spec/models/claim_spec.rb
bundle exec cucumber features/review_claim.feature
```

Suggested commit sequence (keep it in the history):

```
red:   add failing specs for claim approval
green: implement Claim#approve! with the budget guards
refactor: use whole-dollar amounts and locale messages
```
