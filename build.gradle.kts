plugins {
    id("org.jetbrains.intellij.platform") version "2.0.1"
    java
}

group = "com.aneudy2000"
version = providers.gradleProperty("pluginVersion").get()

repositories {
    mavenCentral()
    intellijPlatform {
        defaultRepositories()
        // Required by IntelliJ Platform Gradle Plugin 2.x for the code-instrumentation
        // dependency, even on theme-only plugins.
        intellijDependencies()
    }
}

dependencies {
    intellijPlatform {
        intellijIdeaCommunity("2024.1")
        // Required by Gradle plugin 2.x. The instrumentCode task is disabled below
        // since there's no Java/Kotlin code in a pure theme plugin, but the dependency
        // is still required at configuration time.
        instrumentationTools()
        // No bundled-plugin deps — pure theme plugin.
    }
}

intellijPlatform {
    pluginConfiguration {
        ideaVersion {
            sinceBuild = "231"
            untilBuild = provider { null }   // forward-compatible
        }
    }
    publishing {
        token = providers.environmentVariable("JETBRAINS_MARKETPLACE_TOKEN")
    }
}

// Pure-theme plugin: no Java/Kotlin code to instrument. Skip these tasks so the build
// doesn't try (and fail) on an empty source set.
tasks.named("instrumentCode") { enabled = false }
tasks.named("instrumentTestCode") { enabled = false }
