Feature: Consulta

  @consultar @test
  Scenario: Se crea la orden 1
    Given url 'https://petstore.swagger.io/v2/store/order/'+idPet
    And header Content-Type = 'application/json'
    And header User-Agent = 'PostmanRuntime/7.45.0'
    When method get
    Then status 200
    And print response