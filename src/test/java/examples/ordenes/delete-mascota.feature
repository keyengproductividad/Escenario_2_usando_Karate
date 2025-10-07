Feature: Eliminar

  Background: precondiciones

  @consultar @test
  Scenario: Se crea la orden 1
    Given path 'store/order/',idOrdent
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    When method get
    Then status 200
    And print response

  @eliminar @test
  Scenario: Se elimina la orden 1
    Given url 'https://petstore.swagger.io/v2/store/order/'+idOrden
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    When method delete
    Then status 200
    And print response
    And match response.code == 200

  @consultar @test
  Scenario: Se crea la orden 1
    Given path 'store/order/',idOrdent
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    When method get
    Then status 404
    And print response