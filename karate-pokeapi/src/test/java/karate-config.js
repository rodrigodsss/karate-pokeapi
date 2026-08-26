function fn() {
  var env = karate.env; // valor passado via -Dkarate.env=xxx, default 'dev'
  if (!env) {
    env = 'dev';
  }

  var config = {
    env: env,
    baseUrl: 'https://pokeapi.co/api/v2'
  };

  if (env === 'dev') {
    // configuração de desenvolvimento (mesma API pública, espaço para overrides futuros)
  } else if (env === 'ci') {
    // configuração usada no pipeline de CI/CD
  }

  karate.configure('connectTimeout', 15000);
  karate.configure('readTimeout', 15000);

  return config;
}
