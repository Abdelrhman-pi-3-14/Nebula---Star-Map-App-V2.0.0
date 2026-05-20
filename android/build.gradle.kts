import org.jetbrains.kotlin.gradle.tasks.KotlinCompile

allprojects {
    repositories {
        google()
        mavenCentral()
        flatDir {
            dirs("${project.rootDir}/../unity/unityLibrary/libs")
        }
    }
}

// Ensure build output goes to the root 'build' directory
rootProject.layout.buildDirectory.value(
    rootProject.layout.projectDirectory.dir("../build")
)

subprojects {
    project.afterEvaluate {
        if (project.extensions.findByName("android") != null) {
            val android = project.extensions.getByName("android") as com.android.build.gradle.BaseExtension
            
            // Force SDK 36 as required by latest androidx.core dependencies
            android.compileSdkVersion(36)
            
            android.compileOptions {
                sourceCompatibility = JavaVersion.VERSION_17
                targetCompatibility = JavaVersion.VERSION_17
            }
        }
        
        tasks.withType<JavaCompile>().configureEach {
            sourceCompatibility = "17"
            targetCompatibility = "17"
        }
        
        tasks.withType<KotlinCompile>().configureEach {
            kotlinOptions {
                jvmTarget = "17"
            }
        }
    }
}

// Only override app build directory
subprojects {
    if (project.name == "app") {
        project.layout.buildDirectory.value(
            rootProject.layout.buildDirectory.dir("app").get()
        )
    }
}

// Fix Windows multi-drive / plugin build issues
subprojects {
    tasks.configureEach {
        if (name == "generateDebugUnitTestConfig" ||
            name == "generateReleaseUnitTestConfig"
        ) {
            enabled = false
        }
    }
}

// Cleaned up redundant task-only override

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}