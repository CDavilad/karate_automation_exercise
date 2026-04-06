Feature: TC02 - POST To Search Product
  # API 5: POST /api/searchProduct
  # Verifies that searching by keyword returns matching products.

  Background:
    * url baseUrl

  Scenario: POST search product with keyword 'top' and validate matching results
    Given path '/api/searchProduct'
    And form field search_product = 'top'
    When method POST
    Then status 200
    And match response.responseCode == 200
    And match response.products == '#array'
    * def resultCount = response.products.length
    * print 'Products found for keyword "top": ' + resultCount
    And assert resultCount > 0
    # Every returned product must have the required fields
    And match each response.products ==
      """
      {
        id:       '#number',
        name:     '#string',
        price:    '#string',
        brand:    '#string',
        category: '#object'
      }
      """

  Scenario: POST search product with numeric keyword returns empty or partial results
    Given path '/api/searchProduct'
    And form field search_product = 'xyznonexistentproduct123'
    When method POST
    Then status 200
    And match response.responseCode == 200
    And match response.products == '#array'
    * print 'Products found for unknown keyword: ' + response.products.length
