Feature: TC03 - PUT Update User Account
  # API 11 (setup): POST /api/createAccount  → create a unique test user
  # API 13 (main):  PUT  /api/updateAccount  → update the user's details
  # API 12 (cleanup): DELETE /api/deleteAccount → remove the test user
  #
  # The full lifecycle is kept in one scenario so the test is self-contained
  # and leaves no residual data in the system.

  Background:
    * url baseUrl

  Scenario: Register user, update account via PUT, then clean up
    # ── Generate unique credentials ──────────────────────────────────────────
    * def timestamp   = java.lang.System.currentTimeMillis() + ''
    * def testEmail   = 'karate_put_' + timestamp + '@testkarate.com'
    * def testPassword = 'Karate@1234'

    # ── Step 1: Create user account (setup) ──────────────────────────────────
    Given path '/api/createAccount'
    And form field name          = 'Karate Put User'
    And form field email         = testEmail
    And form field password      = testPassword
    And form field title         = 'Mr'
    And form field birth_date    = '10'
    And form field birth_month   = '5'
    And form field birth_year    = '1992'
    And form field firstname     = 'Karate'
    And form field lastname      = 'PutUser'
    And form field company       = 'Karate Corp'
    And form field address1      = '100 Test Avenue'
    And form field address2      = 'Floor 2'
    And form field country       = 'India'
    And form field zipcode       = '560001'
    And form field state         = 'Karnataka'
    And form field city          = 'Bangalore'
    And form field mobile_number = '9900000001'
    When method POST
    Then status 200
    And match response.responseCode == 201
    And match response.message == 'User created!'
    * print 'Setup: user created → ' + testEmail

    # ── Step 2: Update user account via PUT (focus of this test case) ─────────
    Given path '/api/updateAccount'
    And form field name          = 'Karate Updated User'
    And form field email         = testEmail
    And form field password      = testPassword
    And form field title         = 'Mr'
    And form field birth_date    = '10'
    And form field birth_month   = '5'
    And form field birth_year    = '1992'
    And form field firstname     = 'Karate'
    And form field lastname      = 'Updated'
    And form field company       = 'Updated Corp'
    And form field address1      = '200 Updated Street'
    And form field address2      = 'Suite 300'
    And form field country       = 'India'
    And form field zipcode       = '400001'
    And form field state         = 'Maharashtra'
    And form field city          = 'Mumbai'
    And form field mobile_number = '9900000002'
    When method PUT
    Then status 200
    And match response.responseCode == 200
    And match response.message == 'User updated!'
    * print 'PUT: user updated successfully'

    # ── Step 3: Delete user (cleanup) ─────────────────────────────────────────
    Given path '/api/deleteAccount'
    And form field email    = testEmail
    And form field password = testPassword
    When method DELETE
    Then status 200
    And match response.responseCode == 200
    And match response.message == 'Account deleted!'
    * print 'Cleanup: user deleted → ' + testEmail
