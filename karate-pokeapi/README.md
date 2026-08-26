# Karate PokéAPI Test Suite

Suite de testes de API para a [PokéAPI v2](https://pokeapi.co/), construída com **Karate DSL**, com pipeline de CI/CD via GitHub Actions.

## Sobre o projeto

Este projeto demonstra o uso prático do Karate DSL para testes de API, cobrindo desde requisições básicas até validação estrutural de payloads e encadeamento de chamadas — sem necessidade de código Java para os cenários de teste em si.

## Stack

- **Karate DSL** (v1.4.1)
- **Java 17**
- **Maven**
- **JUnit 5** (runner)
- **GitHub Actions** (CI/CD)

## Estrutura

```
karate-pokeapi/
├── src/test/java/
│   ├── karate-config.js              # configuração global e por ambiente
│   └── pokeapi/
│       ├── pokemon-basico.feature    # GET, status codes, data-driven (Scenario Outline)
│       ├── pokemon-schema.feature    # validação de schema e match avançado
│       ├── pokemon-encadeado.feature # encadeamento de chamadas e reuso com 'call'
│       ├── helper-pokemon.feature    # feature auxiliar reutilizável
│       └── PokemonRunner.java        # runner JUnit 5
├── .github/workflows/
│   └── karate-tests.yml              # pipeline de CI
└── pom.xml
```

## O que a suite cobre

| Feature | Conceitos demonstrados |
|---|---|
| `pokemon-basico.feature` | Requisições GET, validação de status, `match` simples, `Scenario Outline` com `Examples` (data-driven) |
| `pokemon-schema.feature` | Validação de schema completo, `match each`, markers especiais (`#number`, `#string`, `#array`, `#object`), JSONPath (`response.stats[*]`) |
| `pokemon-encadeado.feature` | Reaproveitamento de variáveis entre steps, encadeamento de chamadas (Pokémon → espécie → cadeia evolutiva), reuso de lógica com `call read()` |

## Como rodar localmente

Pré-requisitos: Java 17+ e Maven.

```bash
# clonar o repositório
git clone https://github.com/rodrigodsss/karate-pokeapi.git
cd karate-pokeapi

# rodar toda a suite
mvn test

# rodar com um ambiente específico
mvn -Dkarate.env=ci test

# rodar apenas uma feature
mvn test -Dtest=PokemonRunner -Dkarate.options="classpath:pokeapi/pokemon-schema.feature"
```

O relatório HTML é gerado em `target/karate-reports/`.

## CI/CD

O pipeline em `.github/workflows/karate-tests.yml` roda a suite completa a cada push/PR para `main`, e publica o relatório HTML do Karate e o resumo do Surefire como artefatos do workflow.

## Autor

**Rodrigo Sousa** — QA Automation Engineer / SDET
[LinkedIn](https://www.linkedin.com/in/rodrigo-sousa-qa/) · rodrigodss89@gmail.com
