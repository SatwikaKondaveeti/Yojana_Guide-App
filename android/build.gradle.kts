

plugins {
    // Firebase plugin - used for Google Services (like Auth, Firestore, etc.)
    id("com.google.gms.google-services") version "4.4.3" apply false
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Custom build directory setup
val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

// Redirect subproject builds to unified build folder
subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

// Ensure all subprojects (like :app) are evaluated
subprojects {
    project.evaluationDependsOn(":app")
}

// Clean task to delete build folders
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
