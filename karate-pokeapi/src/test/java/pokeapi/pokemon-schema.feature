Feature: Validação de schema e estrutura de resposta

  Background:
    * url baseUrl

  Scenario: Validar schema completo do payload de um Pokémon
    Given path '/pokemon/ditto'
    When method GET
    Then status 200
    And match response ==
    """
    {
      id: '#number',
      name: '#string',
      height: '#number',
      weight: '#number',
      base_experience: '#number',
      abilities: '#array',
      types: '#array',
      stats: '#array',
      sprites: '#object',
      species: '#object',
      moves: '#array',
      order: '##number',
      is_default: '#boolean'
    }
    """

  Scenario: Validar estrutura de cada item do array de types
    Given path '/pokemon/charizard'
    When method GET
    Then status 200
    And match each response.types ==
    """
    {
      slot: '#number',
      type: { name: '#string', url: '#regex .+/type/\\d+/' }
    }
    """

  Scenario: Validar que charizard possui os tipos fire e flying
    Given path '/pokemon/charizard'
    When method GET
    Then status 200
    * def typeNames = karate.map(response.types, function(t){ return t.type.name })
    And match typeNames contains 'fire'
    And match typeNames contains 'flying'

  Scenario: Validar contagem e presença parcial de stats
    Given path '/pokemon/mewtwo'
    When method GET
    Then status 200
    And match response.stats == '#[6]'
    And match response.stats[*].stat.name contains 'speed'
