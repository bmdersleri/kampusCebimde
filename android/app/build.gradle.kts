import java.util.Properties

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

// #region anahtar_ozellikleri
val anahtarOzellikDosyasi = rootProject.file("key.properties")
val anahtarOzellikleri = Properties()
if (anahtarOzellikDosyasi.exists()) {
    anahtarOzellikDosyasi.inputStream().use { anahtarOzellikleri.load(it) }
}
// #endregion anahtar_ozellikleri

android {
    namespace = "tr.edu.ornek.kampus_cebimde"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    // #region uygulama_kimligi
    defaultConfig {
        applicationId = "tr.edu.ornek.kampus_cebimde"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    // #endregion uygulama_kimligi

    // #region imza_yapilandirmasi
    signingConfigs {
        if (anahtarOzellikDosyasi.exists()) {
            create("release") {
                keyAlias = anahtarOzellikleri.getProperty("keyAlias")
                keyPassword = anahtarOzellikleri.getProperty("keyPassword")
                storeFile = file(anahtarOzellikleri.getProperty("storeFile"))
                storePassword = anahtarOzellikleri.getProperty("storePassword")
            }
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("release")
                ?: signingConfigs.getByName("debug")
        }
    }
    // #endregion imza_yapilandirmasi
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
