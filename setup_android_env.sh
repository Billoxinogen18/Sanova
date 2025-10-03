#!/bin/bash

# M1 MacBook Android Development Environment Setup
# This script sets up the optimal Android development environment for M1 MacBooks

set -e

echo "🚀 Setting up M1 MacBook Android Development Environment..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

# Check if running on M1 Mac
if [[ $(uname -m) != "arm64" ]]; then
    print_error "This script is designed for M1 MacBooks (ARM64). Your architecture: $(uname -m)"
    exit 1
fi

print_status "Detected M1 MacBook (ARM64)"

# Install Homebrew if not present
if ! command -v brew &> /dev/null; then
    print_warning "Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zshrc
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

print_status "Homebrew is installed"

# Install ARM64 JDK (Zulu 17)
print_warning "Installing ARM64 JDK (Zulu 17)..."
brew install --cask zulu@17

# Install ARM64 Android Command Line Tools
print_warning "Installing ARM64 Android Command Line Tools..."
brew install --cask android-commandlinetools

# Install Android SDK components
print_warning "Installing Android SDK components..."
export ANDROID_SDK_ROOT=/opt/homebrew/share/android-commandlinetools
export PATH=$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:$PATH

# Accept licenses and install components
yes | sdkmanager --licenses
sdkmanager --install "platform-tools" "platforms;android-34" "build-tools;34.0.0"

print_status "Android SDK components installed"

# Create optimized Gradle properties
print_warning "Creating optimized Gradle properties..."
mkdir -p ~/.gradle
cat > ~/.gradle/gradle.properties << EOF
# Keep Gradle running in the background for faster builds
org.gradle.daemon=true

# Enable parallel execution
org.gradle.parallel=true

# Use build cache to avoid recompiling unchanged classes
org.gradle.caching=true

# JVM tuning for Apple Silicon
org.gradle.jvmargs=-Xmx4g -XX:+UseParallelGC -XX:MaxMetaspaceSize=512m -Dkotlin.daemon.jvm.options=-Xmx2g
EOF

print_status "Gradle properties configured"

# Setup environment variables
print_warning "Setting up environment variables..."
cat >> ~/.zshrc << EOF

# Android Development Environment (M1 Optimized)
export JAVA_HOME=\$(/usr/libexec/java_home -v 17)
export ANDROID_SDK_ROOT=/opt/homebrew/share/android-commandlinetools
export PATH=\$ANDROID_SDK_ROOT/cmdline-tools/latest/bin:\$ANDROID_SDK_ROOT/platform-tools:\$PATH

# Ensure nvm uses ARM64 Node
alias use-arm-node="arch -arm64 nvm use"
EOF

print_status "Environment variables configured"

# Clear any existing Gradle caches
print_warning "Clearing old Gradle caches..."
rm -rf ~/.gradle/caches ~/.gradle/daemon

print_status "Old Gradle caches cleared"

# Verify installation
print_warning "Verifying installation..."

# Check Java
JAVA_VERSION=$(java -version 2>&1 | head -n 1)
if [[ $JAVA_VERSION == *"Zulu"* ]]; then
    print_status "Java: $JAVA_VERSION"
else
    print_error "Java installation verification failed"
fi

# Check Node architecture
NODE_ARCH=$(node -p process.arch)
if [[ $NODE_ARCH == "arm64" ]]; then
    print_status "Node.js: ARM64"
else
    print_warning "Node.js: $NODE_ARCH (not ARM64)"
fi

# Check Android SDK
if command -v sdkmanager &> /dev/null; then
    print_status "Android SDK: Installed"
else
    print_error "Android SDK installation verification failed"
fi

echo ""
echo -e "${GREEN}🎉 Setup Complete!${NC}"
echo ""
echo "Expected build times:"
echo "• First build: 10-15 minutes (downloads + first compile)"
echo "• Rebuilds: 2-4 minutes"
echo "• Incremental hot reload: <1 minute"
echo ""
echo "To apply changes, run:"
echo "  source ~/.zshrc"
echo ""
echo "To test your setup:"
echo "  cd your-expo-project"
echo "  expo run:android"
echo ""
echo "For rapid iteration:"
echo "  ./gradlew :app:installDebug -t"
