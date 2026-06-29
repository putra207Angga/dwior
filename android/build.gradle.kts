allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    configurations.all {
        exclude(group = "com.android.support", module = "support-compat")
        exclude(group = "com.android.support", module = "support-media-compat")
        exclude(group = "com.android.support", module = "support-core-ui")
        exclude(group = "com.android.support", module = "support-core-utils")
        exclude(group = "com.android.support", module = "support-vector-drawable")
        exclude(group = "com.android.support", module = "animated-vector-drawable")
        exclude(group = "com.android.support", module = "support-annotations")
        exclude(group = "com.android.support", module = "support-v4")
    }
    project.evaluationDependsOn(":app")
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    // 1. Fix Manifest & Namespace for plugins that haven't updated for AGP 8+
    if (project.name == "qr_code_scanner" || project.name == "barcode_scan2") {
        val patchTask = tasks.register("patchManifest") {
            doLast {
                val manifestFile = project.file("src/main/AndroidManifest.xml")
                if (manifestFile.exists()) {
                    val content = manifestFile.readText()
                    if (content.contains("package=")) {
                        val newContent = content.replace(Regex("\\s+package=\"[^\"]*\""), "")
                        manifestFile.writeText(newContent)
                        logger.lifecycle("dwior-patcher: Successfully patched ${project.name} manifest.")
                    }
                }
            }
        }

        // Hook the patch task to run before manifest processing
        tasks.configureEach {
            if (name.contains("Manifest") && name != "patchManifest") {
                dependsOn(patchTask)
            }
        }

        plugins.withId("com.android.library") {
            val android = project.extensions.findByName("android") as? com.android.build.gradle.BaseExtension
            android?.apply {
                // Use the EXACT package name found in the original manifest
                if (project.name == "qr_code_scanner") namespace = "net.touchcapture.qr.flutterqr"
                if (project.name == "barcode_scan2") namespace = "de.mintware.barcode_scan"
            }
        }
    }

    // Fix connectivity_plus plugin for AGP 8+
    if (project.name == "connectivity_plus") {
        plugins.withId("com.android.library") {
            val android = project.extensions.findByName("android") as? com.android.build.gradle.BaseExtension
            android?.apply {
                namespace = "dev.fluttercommunity.plus.connectivity"
                compileSdkVersion(34)
            }
        }
    }



    // 2. Resolve "Inconsistent JVM Target" by matching Kotlin target to Java target
    // We avoid forcing Java to 17 on the extension to prevent "finalized" errors.
    // Instead, we let Kotlin follow whatever Java is already using (usually 1.8 for plugins).
    fun configureKotlinJvmTarget(project: Project) {
        val android = project.extensions.findByName("android") as? com.android.build.gradle.BaseExtension
        android?.apply {
            tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>().configureEach {
                compilerOptions {
                    when (compileOptions.targetCompatibility) {
                        JavaVersion.VERSION_1_1 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_2 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_3 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_4 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_5 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_6 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_7 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_1_8 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_1_8)
                        JavaVersion.VERSION_11 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_11)
                        JavaVersion.VERSION_17 -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
                        else -> jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
                    }
                }
            }
        }
    }

    plugins.withId("com.android.library") { configureKotlinJvmTarget(project) }
    plugins.withId("com.android.application") { configureKotlinJvmTarget(project) }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
