@ignore
Feature: Login (training)
  Background:
  Scenario: Login returns a token-like value
    * url baseUrl
    * configure headers = commonHeaders

    Given path 'app', 'per','api','howden/login'
    And headers { 'Authorization': '#(authHeader)' }
    When method post
    Then status 200
    * def toke = response.token