pluginManagement {
    def flutterSdkPath = {
        def properties = new Properties()
        file("local.properties").withInputStream { properties.load(it) }
        def flutterSdkPath = properties.getProperty("flutter.sdk")
        if (!flutterSdkPath) {
            throw new GradleException("flutter.sdk not set in local.properties")
        }
        return flutterSdkPath
    }

    settings.ext.flutterSdkPath = flutterSdkPath()

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

plugins {
    id "dev.flutter.flutter-plugin-loader" version "1.0.0"
}

include ":app"

def localPropertiesFile = new File(rootProject.projectDir, "local.properties")
def properties = new Properties()

assert localPropertiesFile.exists()
localPropertiesFile.withInputStream { stream -> properties.load(stream) }

def flutterSdkPath = properties.getProperty("flutter.sdk")
assert flutterSdkPath != null, "flutter.sdk not set in local.properties"
assert flutterSdkPath.endsWith(File.separator), "flutter.sdk must end with a file separator"
assert file(flutterSdkPath).isDirectory(), "flutter.sdk is not a directory"

def flutterEngineVersion = file(File.separator + flutterSdkPath + "packages" + File.separator + "flutter_tools" + File.separator + "gradle" + File.separator + "flutter_gradle_version.gradle").text.trim()
assert flutterEngineVersion != null, "Unable to read flutter engine version from gradle"

gradle.ext.flutterEngineVersion = flutterEngineVersion

def flutterRoot = settingsDir.parentFile.parentFile.absolutePath
def localProperties = new Properties()
def localPropertiesPath = new File(flutterRoot, "local.properties")
if (localPropertiesPath.exists()) {
    localPropertiesPath.withReader('UTF-8') { reader ->
        localProperties.load(reader)
    }
}

def flutterSdk = localProperties.getProperty("flutter.sdk")
if (flutterSdk == null) {
    throw new GradleException("flutter.sdk not set in local.properties")
}
