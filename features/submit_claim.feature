Feature: Members submit claims

  Background:
    Given a society "Music Club" with balance "1000"
    And a member "mia@music.hk" of "Music Club"
    And I am logged in as "mia@music.hk"

  Scenario: Submit a claim
    When I submit a claim "Concert poster printing" for "120"
    Then I should see "Claim submitted"
    And I should see "Concert poster printing"
    And I should see "HK$1,000"

  Scenario: The amount must be positive
    When I submit a claim "Free samples" for "0"
    Then I should see "Amount must be greater than 0"
