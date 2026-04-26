plugins {
    id("com.android.application")
    id("kotlin-android")
    // El plugin de Flutter debe ir después
    id("dev.flutter.flutter-gradle-plugin")
    // --- CAMBIO 1: AGREGAR ESTO PARA FIREBASE ---
    id("com.google.gms.google-services") 
}

android {
    namespace = "com.example.sense_vora"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID
        applicationId = "com.example.sense_vora"
        // --- CAMBIO 2: CAMBIAR ESTO A 23 ---
        minSdk = flutter.minSdkVersion  // Antes decía: flutter.minSdkVersion
        
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
