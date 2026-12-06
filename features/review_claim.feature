Feature: Officers review claims

  Background:
    Given a society "Music Club" with balance "1000"
    And a member "mia@music.hk" of "Music Club"
    And an officer "oscar@music.hk" of "Music Club"

  Scenario: Approve a claim
    Given a submitted claim "Sheet music" for "250" by "mia@music.hk"
    When I am logged in as "oscar@music.hk"
    And I approve the claim "Sheet music"
    Then I should see "Claim approved"
    And I should see "HK$750"

  Scenario: An officer cannot approve their own claim
    Given a submitted claim "Laptop stand" for "50" by "oscar@music.hk"
    When I am logged in as "oscar@music.hk"
    And I directly request approval of the claim "Laptop stand"
    Then I should see "cannot approve your own claim"
    And I should see "HK$1,000"

  Scenario: A claim larger than the budget is refused
    Given a submitted claim "New projector" for "2000" by "mia@music.hk"
    When I am logged in as "oscar@music.hk"
    And I approve the claim "New projector"
    Then I should see "does not have enough budget"
    And I should see "HK$1,000"

  Scenario: A rejected claim can be revised
    Given a submitted claim "Team dinner" for "300" by "mia@music.hk"
    When I am logged in as "oscar@music.hk"
    And I reject the claim "Team dinner"
    Then I should see "Claim rejected"
    When I am logged in as "mia@music.hk"
    And I visit the page for the claim "Team dinner"
    And I fill in the amount with "180"
    And I press "Resubmit claim"
    Then I should see "Claim updated and resubmitted"
    And I should see "Revised"
