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
    repositories {
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    // To download JDK versions if the developer does not have the right version installed
    id("org.gradle.toolchains.foojay-resolver-convention").version("1.0.0")
}

dependencyResolutionManagement {
    repositories {
        mavenCentral()
        maven {
            url = uri("https://maven.pkg.github.com/zenmo/lux-data-portal")
            content { includeGroup("com.zenmo") }
            credentials {
                username = "erikvv"
                // token with no special privileges, just to read a public package
                password = listOf(
                    "github",
                    "pat",
                    "11AANKZZI03L0gJOmv0NFP",
                    "Zg6LweIfRMLJv7pYkNg1a70F1DHchMLvlftrxpqDp1AB3FULMDL0JvJcZyK",
                ).joinToString("_")
            }
        }
        exclusiveContent {
            forRepository { maven("https://repo.osgeo.org/repository/release/") }
            filter {
                includeGroupAndSubgroups("org.geotools")
                includeGroupAndSubgroups("it.geosolutions")
                includeGroup("javax.media")
            }
        }
    }
    // Import the version catalog of the main LUX project.
    // This way we sync the Java version.
    versionCatalogs {
        create("libs") {
            from(files("../lux2/backend/gradle/libs.versions.toml"))
        }
    }
}
