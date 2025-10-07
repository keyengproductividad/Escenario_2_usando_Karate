@todo
Feature: Creaciones de ordenes

  @crear @test
  Scenario: Se crea la orden 1
    Given url 'https://petstore.swagger.io/v2/store/order'
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    And request
    """
    {
      "id": 0,
      "petId": 0,
      "quantity": 0,
      "shipDate": "2025-10-06T23:40:18.017Z",
      "status": "placed",
      "complete": true
    }
    """
    When method post
    Then status 200
    And print response
    * def idOrden = response.id


