import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing: the keystore and its passwords are described in android/key.properties
// (keys: storeFile, storePassword, keyAlias, keyPassword). This file and the keystore are never versioned.
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

fun requiredKeystoreProperty(name: String): String =
    keystoreProperties.getProperty(name)?.takeIf { it.isNotBlank() }
        ?: throw GradleException("Missing '$name' in ${keystorePropertiesFile.path}")

// Impeller, the rendering engine of Flutter, is used by default. For the devices that display badly with it, a version
// without it can be built: `flutter build apk --release --android-project-arg=impeller=false`.
// Flutter deprecated this opt-out: it will disappear in an upcoming version.
val impellerProperty = providers.gradleProperty("impeller").getOrElse("true")
val impellerEnabled = impellerProperty.toBooleanStrictOrNull()
    ?: throw GradleException("The 'impeller' property must be 'true' or 'false', not '$impellerProperty'")

android {
    namespace = "fr.pascalwils.scoring_pad"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "fr.pascalwils.scoring_pad"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["enableImpeller"] = impellerEnabled.toString()
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                keyAlias = requiredKeystoreProperty("keyAlias")
                keyPassword = requiredKeystoreProperty("keyPassword")
                storeFile = rootProject.file(requiredKeystoreProperty("storeFile"))
                storePassword = requiredKeystoreProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            // Never sign a release with the debug key: it is public, anyone could sign an "update" of the app
            signingConfig = signingConfigs.findByName("release")

            // R8 removes and renames the unused Java and Kotlin code, and shrinkResources the unused resources.
            // The rules specific to the application are in proguard-rules.pro (those of Flutter and of the plugins
            // come with them). The mapping file to read a stack trace is in build/app/outputs/mapping/release.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }
}

// Fail fast, with an explicit message, instead of building an unsigned or debug-signed release
gradle.taskGraph.whenReady {
    val releaseRequested = allTasks.any {
        it.project == project && (it.name == "assembleRelease" || it.name == "bundleRelease" || it.name == "packageRelease")
    }
    if (releaseRequested && !keystorePropertiesFile.exists()) {
        throw GradleException(
            "Release signing is not configured: create ${keystorePropertiesFile.path} " +
                "with the keys storeFile, storePassword, keyAlias and keyPassword."
        )
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
