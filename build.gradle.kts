plugins {
    kotlin("jvm") version "1.8.0"
    application
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4")
    // 如果需要进行实际的网络请求，可以添加以下依赖之一
    // implementation("io.ktor:ktor-client-core:2.2.4")
    // implementation("io.ktor:ktor-client-cio:2.2.4")
    // 或者
    // implementation("com.squareup.okhttp3:okhttp:4.10.0")
}

application {
    mainClass.set("NetworkRequestWithCoroutinesKt")
}