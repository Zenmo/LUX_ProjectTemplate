plugins {
    id("java")
    id("application")
    // commented out to prevent the formatter from running accidentally
//    id("com.diffplug.spotless") version "8.9.0"
}

application {
    mainClass.set("energy.lux.projecttemplate.RunProjectTemplate")
}

//spotless {
//    java {
//        princeOfSpace()
//        target("src/**/*.java")
//    }
//}

java {
    toolchain {
        languageVersion.set(JavaLanguageVersion.of(libs.versions.java.get()))
    }
}

dependencies {
    implementation("energy.lux:Engine:local")
    implementation("energy.lux:Loader:local")
    implementation("energy.lux:DataAssembler:local")
    implementation("energy.lux:UIService:local")
}

val repoRoot = projectDir.parentFile

// The deployed backend serves the built frontend from its resources (http4k static file server). Vite writes
// the production bundle to frontend/dist; this task copies it under a generated resources source dir so
// it lands in the jar / distribution classpath as `public/`. It no-ops when there is no dist yet, so a plain
// `gradlew runProjectTemplate` during frontend development is unaffected.
val syncFrontendDist = tasks.register<Sync>("syncFrontendDist") {
    group = "build"
    description = "Copy frontend/dist into the backend resources so http4k can serve it."
    // Local val, not a top-level script property: the configuration cache cannot serialize a spec
    // that captures the build script object.
    val dist = repoRoot.resolve("frontend/dist")
    from(dist)
    into(layout.buildDirectory.dir("generated/frontend/public"))
    onlyIf { dist.isDirectory }
}

sourceSets {
    main {
        resources {
            srcDir(layout.buildDirectory.dir("generated/frontend"))
        }
    }
}

tasks.named("processResources") {
    dependsOn(syncFrontendDist)
}

tasks.register<JavaExec>("runDataAssemblerProjectTemplate") {
    workingDir = repoRoot
    group = "application"
    mainClass.set("energy.lux.projecttemplate.RunDataAssemblerProjectTemplate")
    classpath = sourceSets["main"].runtimeClasspath
}

tasks.register<JavaExec>("runProjectTemplate") {
    workingDir = repoRoot
    group = "application"
    mainClass.set("energy.lux.projecttemplate.RunProjectTemplate")
    classpath = sourceSets["main"].runtimeClasspath
    standardInput = System.`in`
}

// secrets.env is gitignored and holds the Vallum credentials. Every JavaExec task in this build
// gets its entries as environment variables, so System.getenv("VALLUM_CLIENT_ID") resolves in a plain
// `gradlew runX` without a shell wrapper. Absent file -> empty map, so a checkout without secrets still builds.
val secretsEnv: Map<String, String> = repoRoot.resolve("secrets.env").let { file ->
    if (!file.exists()) emptyMap() else file.readLines()
        .map { it.trim().removePrefix("export ").trim() }
        .filter { it.isNotEmpty() && !it.startsWith("#") && it.contains("=") }
        .associate { line -> line.substringBefore('=').trim() to line.substringAfter('=').trim().removeSurrounding("\"").removeSurrounding("'") }
}

// Applied here rather than per task so any JavaExec added later inherits the credentials automatically.
tasks.withType<JavaExec>().configureEach {
    environment(secretsEnv)
}
