package api;

import com.intuit.karate.junit5.Karate;

/**
 * JUnit 5 runner that discovers and executes all
 * .feature files inside the api package directory.
 *
 * Run with: mvn test
 */
class ApiRunner {

    @Karate.Test
    Karate testAll() {
        return Karate.run().relativeTo(getClass());
    }
}
