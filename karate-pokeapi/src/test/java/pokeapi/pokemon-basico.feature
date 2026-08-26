Feature: Consultas básicas de Pokémon

  Background:
    * url baseUrl

  Scenario: Buscar Pikachu por nome e validar dados essenciais
    Given path '/pokemon/pikachu'
    When method GET
    Then status 200
    And match response.name == 'pikachu'
    And match response.id == 25
    And match response.height == '#number'
    And match response.weight == '#number'

  Scenario: Buscar Pokémon por ID
    Given path '/pokemon/1'
    When method GET
    Then status 200
    And match response.name == 'bulbasaur'

  Scenario: Buscar Pokémon inexistente retorna 404
    Given path '/pokemon/pokemon-que-nao-existe'
    When method GET
    Then status 404

  Scenario Outline: Validar nome de múltiplos Pokémon (data-driven)
    Given path '/pokemon/' + id
    When method GET
    Then status 200
    And match response.name == nome

    Examples:
      | id | nome       |
      | 4  | charmander |
      | 7  | squirtle   |
      | 25 | pikachu    |
