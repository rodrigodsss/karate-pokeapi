package pokeapi;

import com.intuit.karate.junit5.Karate;

class PokemonRunner {

    @Karate.Test
    Karate testAll() {
        return Karate.run("pokeapi").relativeTo(getClass());
    }
}
