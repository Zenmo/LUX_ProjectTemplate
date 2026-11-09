rootProject.name = "LUX_ProjectTemplate"

// This creates a composite build
includeBuild("../lux2/backend") {
    dependencySubstitution {
        substitute(module("energy.lux:Engine")).using(project(":Engine"))
        substitute(module("energy.lux:Loader")).using(project(":Loader"))
        substitute(module("energy.lux:UIService")).using(project(":UIService"))
        substitute(module("energy.lux:DataAssembler")).using(project(":DataAssembler"))
    }
}

pluginManagement {
    // Repositories shared with the lux build, so lux's own dependencies (e.g. uplux) resolve here too.
    // See lux2/backend/build-logic/src/main/kotlin/energy.lux.repositories.settings.gradle.kts
    includeBuild("../lux2/backend/build-logic")
    repositories {
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id("energy.lux.repositories")
    // To download JDK versions if the developer does not have the right version installed
    id("org.gradle.toolchains.foojay-resolver-convention").version("1.0.0")
}

dependencyResolutionManagement {
    // Import the version catalog of the main LUX project.
    // This way we sync the Java version.
    versionCatalogs {
        create("libs") {
            from(files("../lux2/backend/gradle/libs.versions.toml"))
        }
    }
}
