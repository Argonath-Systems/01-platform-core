# Platform Core Build Configuration

# Default recipe - list all available commands
default:
    @just --list

# Display module information
info:
    @echo "Module: Platform Core"
    @echo "GroupId: com.argonathsystems"
    @echo "ArtifactId: argonath-mithril-forge-core"
    @echo "Version: 1.0.0-SNAPSHOT"
    @echo "Type: platform"

# Compile the project
compile:
    @echo "🔨 Compiling Platform Core..."
    mvn clean compile -DskipTests

# Run all tests
test:
    @echo "🧪 Running tests for Platform Core..."
    mvn test

# Package the artifact
package:
    @echo "📦 Packaging Platform Core..."
    mvn clean package

# Install to local Maven repository
install:
    @echo "📥 Installing Platform Core to local repository..."
    mvn clean install

# Deploy to configured repository
deploy:
    @echo "🚀 Deploying Platform Core..."
    mvn clean deploy

# Clean build artifacts
clean:
    @echo "🧹 Cleaning Platform Core..."
    mvn clean

# Validate POM file
validate:
    @echo "✅ Validating Platform Core POM..."
    mvn validate

# Run with detailed output
verbose-build:
    @echo "🔍 Building Platform Core (verbose)..."
    mvn clean install -X

# Generate project documentation
docs:
    @echo "📚 Generating documentation for Platform Core..."
    mvn javadoc:javadoc

# Check for dependency updates
dependency-check:
    @echo "🔍 Checking dependencies for Platform Core..."
    mvn versions:display-dependency-updates

# Format code (if spotless is configured)
format:
    @echo "✨ Formatting code for Platform Core..."
    @if grep -q "spotless" pom.xml 2>/dev/null; then \
        mvn spotless:apply; \
    else \
        echo "⚠️  Spotless not configured for this module"; \
    fi

# Run quick verification (compile + test)
verify:
    @echo "🔍 Verifying Platform Core..."
    mvn clean verify

# Show dependency tree
dep-tree:
    @echo "🌳 Dependency tree for Platform Core:"
    mvn dependency:tree

# Help - show all available commands with descriptions
help:
    @echo "Available commands for Platform Core:"
    @echo ""
    @echo "  compile          - Compile source code"
    @echo "  test             - Run all tests"
    @echo "  package          - Create JAR artifact"
    @echo "  install          - Install to local Maven repository"
    @echo "  deploy           - Deploy to remote repository"
    @echo "  clean            - Remove build artifacts"
    @echo "  validate         - Validate POM configuration"
    @echo "  verify           - Run full verification (compile + test)"
    @echo "  docs             - Generate Javadoc documentation"
    @echo "  dependency-check - Check for dependency updates"
    @echo "  dep-tree         - Show dependency tree"
    @echo "  format           - Format source code"
    @echo "  verbose-build    - Build with verbose output"
    @echo "  info             - Display module information"
    @echo "  help             - Show this help message"
