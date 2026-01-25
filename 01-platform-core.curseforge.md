# Platform Core - Parent POM for Lord of the Tales

## 📋 Project Information

**Title:** Platform Core - Build Infrastructure  
**Project Type:** Parent POM / Build System  
**Current Version:** 1.0.0  
**Maven Coordinates:** `com.argonathsystems:platform-core:1.0.0-SNAPSHOT`  
**License:** All Rights Reserved

## 🎯 Purpose

The **Platform Core** is the root parent POM that defines the build infrastructure for the entire Lord of the Tales ecosystem. It centralizes dependency management, compiler configuration, plugin versions, and build profiles to ensure consistency across all 15+ repositories.

## 📦 What's Included

- **Compiler Configuration**: Java 25 with preview features enabled
- **Dependency Management**: Centralized version control for Hytale API, Adventure, JUnit, Mockito
- **Maven Plugin Configuration**: Compiler, Surefire, Javadoc, Source, Shade plugins
- **Build Profiles**: Development, testing, and production profiles
- **Repository Management**: Central repository configuration

## ✨ Key Features

### Java 25 with Preview Features

```xml
<properties>
    <maven.compiler.source>25</maven.compiler.source>
    <maven.compiler.target>25</maven.compiler.target>
    <maven.compiler.enablePreview>true</maven.compiler.enablePreview>
</properties>
```

### Centralized Dependency Versions

```xml
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>com.hypixel.hytale</groupId>
            <artifactId>hytale-server-api</artifactId>
            <version>${hytale.version}</version>
        </dependency>
    </dependencies>
</dependencyManagement>
```

### Build Profiles

**Development**: Fast builds, skips tests  
**Testing**: Full test coverage, integration tests  
**Production**: Optimized builds, minified JARs, full JavaDoc

## 🚀 Installation

### For Child Projects

```xml
<parent>
    <groupId>com.argonathsystems</groupId>
    <artifactId>platform-core</artifactId>
    <version>1.0.0-SNAPSHOT</version>
</parent>
```

## 🏗️ Architecture

```
Platform Core (Parent POM)
    ├── 01-platform-sdk
    ├── All Frameworks (02-*, 03-*, 04-*, 05-*)
    ├── All Adapters (02-adapter-*)
    └── All Mods (06-*)
```

## 🏷️ Tags

`parent-pom` `build-infrastructure` `maven` `java-25` `hytale` `lord-of-the-tales` `dependency-management` `argonath-systems`

## 🔗 Links

- **GitHub**: https://github.com/Argonath-Systems/01-platform-core
- **Issues**: https://github.com/Argonath-Systems/01-platform-core/issues
- **Releases**: https://github.com/Argonath-Systems/01-platform-core/releases

## 📝 Changelog

### Version 1.0.0 (2025-01-25)
- Initial release
- Java 25 with preview features
- Centralized dependency management
- Build profiles configured

## 📄 License

Copyright © 2025 Argonath Systems. All rights reserved.
