# Society Claims

CSCI 3100 course project, Option C (student society expense claims).
Course demonstration only. All people, societies and amounts are fictional.

- **Live demo:** `<add the Render URL here>`
- **CI:** `<add the GitHub Actions run URL here>`
- **Graded commit:** `<add the commit SHA here>`
- **Video:** `<add the video link here>`

## Team and topic

- Members: `<name>`, `<name>` (delete one name for solo)
- Topic: Option C - student society expense claims

## What it does

A member submits an expense claim. An officer of the same society approves or
rejects it. Approving takes the amount out of the society budget, once. A
rejected claim can be edited and resubmitted; an approved claim cannot.

Implemented: login, two roles, two societies, create/read claims, approve,
reject, revise, status filter, budget display, 404 isolation.

## Demo accounts

All passwords are `password`.

| Role | Society | Email |
|---|---|---|
| Member | Music Club | `member@music.hk` |
| Officer | Music Club | `officer@music.hk` |
| Member | Drama Society | `member@drama.hk` |
| Officer | Drama Society | `officer@drama.hk` |

Music budget: HK$750. Drama budget: HK$100.

## Rules

1. Title required; amount is a positive whole number of HK dollars.
2. A member cannot approve their own claim.
3. Approving reduces the budget exactly once.
4. A claim larger than the budget cannot be approved.
5. Only rejected claims can be revised.
6. Members see only their own claims; another society gets 404.
7. Only officers can approve or reject.

## Run

Ruby 3.3.8, Rails 7.1.6, SQLite.

```bash
bundle install
bundle exec rails db:prepare
bundle exec rails db:seed
bundle exec rails server
```

Open <http://localhost:3000>.

## Tests

```bash
bundle exec rspec              # model + request specs
bundle exec cucumber           # acceptance tests
start coverage/index.html      # Windows: open the coverage report
```

Last run: 33 RSpec examples, 0 failures, 95.5% line coverage (SimpleCov);
8 Cucumber scenarios passing.

## One TDD/BDD iteration

Story: as an officer, I approve a claim so the budget is reduced once.

- Acceptance test: `features/review_claim.feature`, "Approve a claim".
- Unit test: `spec/models/claim_spec.rb`, "approves the claim and reduces the budget".
- Implementation: `Claim#approve!` checks status, self-approval and budget, then
  updates the budget and status in one transaction.
- Red commit: `<URL>` | Green commit: `<URL>`
- More detail: `docs/tdd-iteration.md`.

## CI

`.github/workflows/ci.yml` runs RSpec and Cucumber on pushes to `main` and on
pull requests.
Latest run: `<URL>`.

## Deploy

Render Web Service:

- Build: `bundle install`
- Start: `bundle exec rails db:prepare && bundle exec rails db:seed && bundle exec rails server -b 0.0.0.0`
- Env: `RAILS_ENV=production`, `RAILS_LOG_TO_STDOUT=1`, `SECRET_KEY_BASE=<rails secret>`

The free instance sleeps when unused; SQLite is re-seeded on boot.

## Known limitations

- One society per user.
- No receipt upload, no rejection reason, no record of who approved.
- SQLite on the free deployment is not durable across restarts.
- No email notifications.

## Reused code and AI

Built with the Rails Guides and the course textbook. No code copied from other
groups. AI tools: `<tool>`, used for `<what>`; all code was reviewed and tested
by the team.
