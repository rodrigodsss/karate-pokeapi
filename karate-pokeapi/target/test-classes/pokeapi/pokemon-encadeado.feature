Feature: Encadeamento de chamadas e reaproveitamento de dados

  Background:
    * url baseUrl

  Scenario: Buscar espécie a partir do Pokémon e validar cadeia evolutiva
    Given path '/pokemon/eevee'
    When method GET
    Then status 200
    * def speciesUrl = response.species.url

    Given url speciesUrl
    When method GET
    Then status 200
    And match response.name == 'eevee'
    * def evolutionChainUrl = response.evolution_chain.url

    Given url evolutionChainUrl
    When method GET
    Then status 200
    And match response.chain.species.name == 'eevee'

  Scenario: Reutilizar feature auxiliar para buscar um Pokémon aleatório da geração 1
    * def pokemonHelper = call read('helper-pokemon.feature') { id: 39 }
    * match pokemonHelper.nome == 'jigglypuff'

  Scenario: Comparar altura de dois Pokémon usando dados encadeados
    Given path '/pokemon/pikachu'
    When method GET
    Then status 200
    * def alturaPikachu = response.height

    Given path '/pokemon/onix'
    When method GET
    Then status 200
    * def alturaOnix = response.height

    * assert alturaOnix > alturaPikachu
