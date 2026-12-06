# Three-minute demo script

Record with the **graded commit** running (local server or the deployed URL).
No editing or effects are needed; the rubric only cares about content.

## Before you record

```bash
bundle exec rails db:prepare
bundle exec rails db:seed
bundle exec rails server
```

Open two browser windows (or one normal + one private window) so you can switch
accounts without logging out in the middle of a shot.

Seeded state of **Music Club** (budget HK$750):

- `Sheet music printing` — approved, HK$250
- `Concert poster printing` — submitted, HK$120
- `Team lunch after the concert` — revised, HK$180

Seeded state of **Drama Society** (budget HK$100): one approved claim.

## Shot list

| Time | What to show | What to say |
|---|---|---|
| 0:00–0:15 | The login page, then the claims list | "Society Claims: members submit expense claims, officers approve them, and each approval reduces that society's budget. Each society is separate." |
| 0:15–0:35 | Log in as `member@music.hk` | "A member sees only their own claims, and the budget in the header." Point at the three seeded claims. |
| 0:35–0:55 | Submit "Concert poster printing 2" for HK$100 | "Submitting a claim does not touch the budget." |
| 0:55–1:05 | Submit "New projector" for HK$5,000 | "A claim bigger than the budget can be submitted, but it can never be approved." |
| 1:05–1:30 | Log in as `officer@music.hk`, open "Concert poster printing 2", click **Approve** | "The officer sees every claim of their society. Approving takes HK$100 out of the budget: HK$750 becomes HK$650." |
| 1:30–1:50 | Open the HK$5,000 claim and click **Approve** | **Invalid action #1:** "The society does not have enough budget." The balance stays HK$650. |
| 1:50–2:10 | Copy the URL of a Music claim, switch to the window logged in as `member@drama.hk`, paste the URL | **Invalid action #2:** 404. "Another society cannot open this claim, even with the exact URL." |
| 2:10–2:25 | Log back in as `member@music.hk` and open a claim that is not theirs by URL | **Invalid action #3:** 404. "A member cannot open another member's claim." |
| 2:25–2:45 | Terminal: `bundle exec rspec`, then `bundle exec cucumber` | "Model and request specs cover the rules; the Cucumber scenarios replay the user stories. Both are green." |
| 2:45–3:00 | The GitHub Actions page | "CI runs the same two commands on every push." |

## Checklist before uploading

- [ ] The video uses the submitted commit, not an older version.
- [ ] At least one invalid action / access restriction is shown (here: three).
- [ ] Both roles and both societies appear.
- [ ] The link is accessible to the TAs until grading is finished.
- [ ] No real personal data or secrets appear on screen.
