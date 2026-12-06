Feature: Societies are isolated from each other

  Background:
    Given a society "Music Club" with balance "1000"
    And a society "Drama Society" with balance "500"
    And a member "mia@music.hk" of "Music Club"
    And an officer "dana@drama.hk" of "Drama Society"
    And a submitted claim "Sheet music" for "250" by "mia@music.hk"

  Scenario: An officer from another society cannot open the claim
    When I am logged in as "dana@drama.hk"
    And I visit the page for the claim "Sheet music"
    Then I should get a 404 page

  Scenario: A member cannot approve a claim
    When I am logged in as "mia@music.hk"
    And I directly request approval of the claim "Sheet music"
    Then I should get a 404 page
