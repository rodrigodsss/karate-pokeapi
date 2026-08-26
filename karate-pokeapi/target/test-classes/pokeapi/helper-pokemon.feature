@ignore
Feature: Helper reutilizável para buscar Pokémon por ID

  Scenario:
    Given url 'https://pokeapi.co/api/v2'
    And path '/pokemon/' + id
    When method GET
    Then status 200
    * def nome = response.name
