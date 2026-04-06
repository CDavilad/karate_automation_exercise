Feature: TC04 - DELETE User Account
  # API 11 (setup): POST /api/createAccount   → create a unique test user
  # API 12 (main):  DELETE /api/deleteAccount → permanently remove the account
  #
  # A GET to /api/getUserDetailByEmail is performed after deletion to confirm
  # the account no longer exists (responseCode 404 expected).

  Background:
    * url baseUrl

  Scenario: Register user and delete account via DELETE
    # ── Generate unique credentials ──────────────────────────────────────────
    * def timestamp    = java.lang.System.currentTimeMillis() + ''
    * def testEmail    = 'karate_del_' + timestamp + '@testkarate.com'
    * def testPassword = 'Delete@1234'

    # ── Step 1: Create user account (setup) ──────────────────────────────────
    Given path '/api/createAccount'
    And form field name          = 'Karate Delete User'
    And form field email         = testEmail
    And form field password      = testPassword
    And form field title         = 'Mrs'
    And form field birth_date    = '20'
    And form field birth_month   = '8'
    And form field birth_year    = '1990'
    And form field firstname     = 'Karate'
    And form field lastname      = 'Delete'
    And form field company       = 'Delete Corp'
    And form field address1      = '300 Remove Road'
    And form field address2      = ''
    And form field country       = 'United States'
    And form field zipcode       = '10001'
    And form field state         = 'New York'
    And form field city          = 'New York City'
    And form field mobile_number = '1234567890'
    When method POST
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    * print 'Setup: user created → ' + testEmail

    # ── Step 2: Delete user account via DELETE (focus of this test case) ──────
    Given path '/api/deleteAccount'
    And form field email    = testEmail
    And form field password = testPassword
    When method DELETE
    Then status 200
    And match response.responseCode == 200
    And match response.message == 'Account deleted!'
    * print 'DELETE: user account deleted successfully'

    # ── Step 3: Verify account no longer exists via GET ───────────────────────
    Given path '/api/getUserDetailByEmail'
    And param email = testEmail
    When method GET
    Then status 200
    And match response.responseCode == 404
    And match response.message == 'Account not found with this email, try another email!'
    * print 'Verification: account confirmed deleted (responseCode 404)'
