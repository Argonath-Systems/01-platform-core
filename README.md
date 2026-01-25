# Platform Core

> **Parent POM for all Argonath Systems projects**

[![GitHub](https://img.shields.io/badge/GitHub-Argonath--Systems-181717?logo=github)](https://github.com/orgs/Argonath-Systems/)
[![Maven](https://img.shields.io/badge/Maven-Central%20Config-C71A36?logo=apache-maven)](https://maven.apache.org/)
[![Java](https://img.shields.io/badge/Java-25-orange?logo=openjdk)](https://openjdk.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](../LICENSE)
[![Website](https://img.shields.io/badge/Docs-argonath--systems.github.io-blue)](https://argonath-systems.github.io/00-Argonath-Wiki)

---

## 📋 Overview

This repository contains the **root Maven POM** that defines common build configuration, dependency versions, and plugin settings for all Argonath Systems projects. It serves as the foundation for the entire framework ecosystem.

## 🎯 Purpose

Centralizes critical build configuration:

- ☕ **Java compiler settings** - Java 25 with preview features enabled
- 📦 **Dependency version management** - Single source of truth for all library versions
- 🔧 **Maven plugin configurations** - Compiler, Surefire, Assembly, and more
- 📊 **Common build profiles** - Development, testing, and production profiles
- 🌐 **Repository definitions** - Maven Central, Hytale repos, and custom repositories

## 💻 Usage

### For Module Developers

All child projects inherit from this POM:

```xml
<project>
    <modelVersion>4.0.0</modelVersion>
    
    <!-- Inherit from Platform Core -->
    <parent>
        <groupId>com.argonathsystems</groupId>
        <artifactId>argonathsystems-parent</artifactId>
        <version>1.0.0-SNAPSHOT</version>
        <relativePath>../01-platform-core</relativePath>
    </parent>
    
    <!-- Your module info -->
    <artifactId>your-module-name</artifactId>
    <packaging>jar</packaging>
</project>
```

### Benefits of Inheritance

- ✅ **Automatic version management** - No need to specify versions for managed dependencies
- ✅ **Consistent compiler settings** - All modules use Java 25 with same flags
- ✅ **Pre-configured plugins** - Testing, packaging, and deployment ready out-of-box
- ✅ **Unified build lifecycle** - Same commands work across all modules

## 🚀 Installation

### Option 1: Maven (Recommended)

Install to your local Maven repository:

```bash
cd 01-platform-core
mvn clean install
```

### Option 2: Just Commands

From the Argonath-Systems workspace root:

```bash
just build-all
```

### Verification

Verify installation:

```bash
mvn dependency:tree
# Should show argonathsystems-parent:1.0.0-SNAPSHOT
```

## Architecture

This is the root of the Argonath Systems organization. See the main [MIGRATION_STATUS.md](../MIGRATION_STATUS.md) for the complete migration plan.

## 📦 Managed Dependencies

This POM manages versions for:

| Dependency | Version | Scope | Purpose |
|------------|---------|-------|----------|
| Hytale Server API | Latest Alpha | `provided` | Game engine integration |
| SLF4J API | 2.0.x | `compile` | Logging abstraction |
| JUnit 5 | 5.10.x | `test` | Unit testing framework |
| Mockito | 5.x | `test` | Mocking framework |
| AssertJ | 3.x | `test` | Fluent assertions |

## 📚 Documentation

- 🌐 [**Documentation Website**](https://argonath-systems.github.io/00-Argonath-Wiki)
- 📖 [**Architecture Guide**](https://argonath-systems.github.io/00-Argonath-Wiki/docs/architecture/overview.html)
- 🏗️ [**Build System Guide**](https://argonath-systems.github.io/00-Argonath-Wiki/docs/guides/build-system.html)

## 🤝 Contributing

See [CONTRIBUTING.md](../CONTRIBUTING.md) for development guidelines.

## 💬 Community

- 💬 [**Discord**](https://discord.gg/RK3MtpyH) - Chat and support
- 🐛 [**Issues**](https://github.com/orgs/Argonath-Systems/issues) - Bug reports
- 📖 [**Discussions**](https://github.com/orgs/Argonath-Systems/discussions) - Q&A

## 📄 License

MIT License - Copyright © 2025 Argonath Systems. See [LICENSE](../LICENSE) for details.

---

<div align="center">

Part of the [**Argonath Systems**](https://github.com/orgs/Argonath-Systems/) ecosystem

[Documentation](https://argonath-systems.github.io/00-Argonath-Wiki) • [Discord](https://discord.gg/RK3MtpyH) • [GitHub](https://github.com/orgs/Argonath-Systems/)

</div>

## 🔗 Related Repositories

### Direct Dependencies
- [**01-platform-sdk**](https://github.com/Argonath-Systems/01-platform-sdk) - Platform SDK interfaces

### Framework Ecosystem
- [**02-framework-accessor**](https://github.com/Argonath-Systems/02-framework-accessor) - Accessor API
- [**02-framework-core**](https://github.com/Argonath-Systems/02-framework-core) - Core utilities
- [**03-framework-text-styling**](https://github.com/Argonath-Systems/03-framework-text-styling) - Text formatting
- [**04-framework-condition**](https://github.com/Argonath-Systems/04-framework-condition) - Conditional logic
- [**04-framework-objective**](https://github.com/Argonath-Systems/04-framework-objective) - Objective tracking
- [**05-framework-quest**](https://github.com/Argonath-Systems/05-framework-quest) - Quest system

### Adapters
- [**02-adapter-hytale**](https://github.com/Argonath-Systems/02-adapter-hytale) - Hytale implementation

### Bundles
- [**bundle-core**](https://github.com/Argonath-Systems/bundle-core) - Core bundle
- [**bundle-quest**](https://github.com/Argonath-Systems/bundle-quest) - Quest bundle

### Full Ecosystem
- [**Browse all repositories**](https://github.com/orgs/Argonath-Systems/repositories)
