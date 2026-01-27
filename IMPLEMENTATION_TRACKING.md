# Platform Core - Implementation Tracking

> **Module**: `01-platform-core`  
> **Status**: 📦 PARENT POM ONLY  
> **Last Updated**: 2026-01-27  
> **Version**: 1.0.0

---

## Overview

Platform Core is the **Maven parent POM aggregator** for the Argonath Systems project. It does not contain source code but defines:

- Common dependency versions (BOM)
- Build plugin configurations
- Checkstyle/code quality settings
- Multi-module reactor build order

---

## Implementation Status

| Component | Status | Notes |
|-----------|--------|-------|
| **Parent POM** | ✅ Complete | Aggregates all modules |
| **Dependency BOM** | ✅ Complete | Version management |
| **Checkstyle Config** | ✅ Complete | Code quality rules |
| **Build Plugins** | ✅ Complete | maven-compiler, maven-shade |
| **Source Code** | N/A | Not applicable - parent POM only |

---

## Project Structure

```
01-platform-core/
├── pom.xml              ✅ Complete - Parent POM
├── checkstyle.xml       ✅ Complete - Code style rules
├── CHANGELOG.md         ✅ Complete
├── README.md            ✅ Complete
└── justfile             ✅ Complete - Build commands
```

---

## Managed Dependencies

| Dependency | Version | Purpose |
|------------|---------|---------|
| `platform-sdk` | 1.0.0 | Hytale SDK stub |
| `framework-accessor` | 1.0.0 | Abstraction layer |
| `framework-core` | 1.0.0 | Core utilities |
| `gson` | 2.10.1 | JSON processing |
| `snakeyaml` | 2.2 | YAML processing |
| `slf4j-api` | 2.0.9 | Logging facade |
| `junit-jupiter` | 5.10.1 | Testing |
| `mockito-core` | 5.8.0 | Mocking |

---

## Build Plugins

| Plugin | Version | Purpose |
|--------|---------|---------|
| `maven-compiler-plugin` | 3.12.1 | Java 21 compilation |
| `maven-shade-plugin` | 3.5.1 | Fat JAR creation |
| `maven-checkstyle-plugin` | 3.3.1 | Code style enforcement |
| `maven-surefire-plugin` | 3.2.3 | Unit test execution |

---

## Usage

### Build All Modules
```bash
cd 01-platform-core
mvn clean install
```

### Build with Justfile
```bash
just build-all
```

---

## Roadmap

| Version | Target | Features |
|---------|--------|----------|
| 1.0.0 | ✅ Complete | Initial parent POM |
| 1.1.0 | Q2 2026 | Java 25 migration (Virtual Threads) |
| 2.0.0 | On Hytale Release | Official SDK dependencies |

---

## Changelog

### v1.0.0 (2026-01-27)
- Initial parent POM setup
- Dependency BOM defined
- Checkstyle configuration
- Multi-module build support
