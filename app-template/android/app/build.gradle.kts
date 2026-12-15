plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.aspstudio.app" // fixed for every app; do not change
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    // ASP Studio: Google's public test ad id everywhere except release builds.
    val testAdmobAppId = "ca-app-pub-3940256099942544~3347511713"
    val releaseAdmobAppId = providers.gradleProperty("asp.admobAppId").getOrElse("")

    defaultConfig {
        manifestPlaceholders["admobAppId"] = testAdmobAppId
        // ASP Studio: the app's unique id on Google Play. Set once per app
        // (in android/gradle.properties) and never change it after upload.
        applicationId = providers.gradleProperty("asp.applicationId").get()
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ASP Studio: the upload key lives only in Codemagic's encrypted
    // settings. Codemagic hands it to the build through these variables.
    val keystorePath = System.getenv("CM_KEYSTORE_PATH")
    signingConfigs {
        if (keystorePath != null) {
            create("upload") {
                storeFile = file(keystorePath)
                storePassword = System.getenv("CM_KEYSTORE_PASSWORD")
                keyAlias = System.getenv("CM_KEY_ALIAS")
                keyPassword = System.getenv("CM_KEY_PASSWORD")
            }
        }
    }

    // ASP Studio: the release-only lint pass crashed inside a library
    // (2 Dec 2026). Code checks and tests run in the check workflow instead.
    lint {
        checkReleaseBuilds = false
    }

    buildTypes {
        release {
            // ASP Studio: no code shrinking (R8). On 10 Dec 2026 shrinking
            // removed a class that Google's ad library (through WorkManager)
            // creates by name at startup, so both store apps crashed on
            // launch while the unshrunk check builds worked. A slightly
            // larger app is a fair price for store builds that behave like
            // the tested ones.
            isMinifyEnabled = false
            isShrinkResources = false
            manifestPlaceholders["admobAppId"] =
                releaseAdmobAppId.ifEmpty { testAdmobAppId }
            // ASP Studio: keep rules for classes created by reflection
            // (WorkManager database; app-001 launch crash, 14 Dec 2026).
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
            signingConfig = if (keystorePath != null) {
                signingConfigs.getByName("upload")
            } else {
                // Only for builds made outside the release workflow.
                // Google Play refuses bundles signed this way.
                signingConfigs.getByName("debug")
            }
        }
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
