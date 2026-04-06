Feature: TC01 - GET All Products List
  # API 1: GET /api/productsList
  # Verifies that the endpoint returns a complete, well-structured list of products.

  Background:
    * url baseUrl

  Scenario: GET all products list and validate response structure
    Given path '/api/productsList'
    When method GET
    Then status 200
    And match response.responseCode == 200
    And match response.products == '#array'
    And match response.products[0] ==
      """
      {
        id:       '#number',
        name:     '#string',
        price:    '#string',
        brand:    '#string',
        category: '#object'
      }
      """
    And match response.products[0].category contains
      """
      {
        usertype: { usertype: '#string' },
        category: '#string'
      }
      """
    * def productCount = response.products.length
    * print 'Total products returned: ' + productCount
    And assert productCount > 0
