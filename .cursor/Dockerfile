FROM ubuntu:24.04

# Toolchain versions pinned for reproducible builds of this SonarQube plugin.
# The project targets JDK 1.8 (pom.xml source/target 1.8). Maven 3.6.3 keeps the
# legacy sonar-plugin lifecycle and the JUnit 4.11 test suite working.
ENV JAVA_HOME=/opt/java/current \
    M2_HOME=/opt/maven/current \
    LANG=C.UTF-8

ENV PATH="${JAVA_HOME}/bin:${M2_HOME}/bin:${PATH}"

ARG JDK8_URL="https://github.com/adoptium/temurin8-binaries/releases/download/jdk8u502-b07/OpenJDK8U-jdk_x64_linux_hotspot_8u502b07.tar.gz"
ARG JDK8_SHA256="b8f5440f64f50193c01f67dacba55c9660caffe13b908baf6bd1955f4dd4c3ea"
ARG MAVEN_URL="https://archive.apache.org/dist/maven/maven-3/3.6.3/binaries/apache-maven-3.6.3-bin.tar.gz"
ARG MAVEN_SHA512="c35a1803a6e70a126e80b2b3ae33eed961f83ed74d18fcd16909b2d44d7dada3203f1ffe726c17ef8dcca2dcaa9fca676987befeadc9b9f759967a8cb77181c0"

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates curl git tar gzip; \
    rm -rf /var/lib/apt/lists/*; \
    mkdir -p /opt/java /opt/maven; \
    curl -fsSL "${JDK8_URL}" -o /tmp/jdk8.tar.gz; \
    echo "${JDK8_SHA256}  /tmp/jdk8.tar.gz" | sha256sum -c -; \
    tar -xzf /tmp/jdk8.tar.gz -C /opt/java; \
    ln -sfn "$(find /opt/java -maxdepth 1 -type d -name 'jdk8u*' | head -n1)" /opt/java/current; \
    curl -fsSL "${MAVEN_URL}" -o /tmp/maven.tar.gz; \
    echo "${MAVEN_SHA512}  /tmp/maven.tar.gz" | sha512sum -c -; \
    tar -xzf /tmp/maven.tar.gz -C /opt/maven; \
    ln -sfn "$(find /opt/maven -maxdepth 1 -type d -name 'apache-maven-*' | head -n1)" /opt/maven/current; \
    rm -f /tmp/jdk8.tar.gz /tmp/maven.tar.gz; \
    java -version; \
    mvn -version

USER ubuntu
