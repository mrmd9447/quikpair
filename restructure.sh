#!/bin/bash
# Restructure Flutter project on Unix/Linux/MacOS

cd "c:\Users\mrmd\Documents\newserviceapp\quikpair" 2>/dev/null || cd "$HOME/Documents/newserviceapp/quikpair" 2>/dev/null || {
    echo "Error: Could not find project directory"
    exit 1
}

echo "Restructuring Flutter project..."
echo ""

# Create directories
mkdir -p lib/presentation/providers
mkdir -p lib/presentation/pages/auth
mkdir -p lib/presentation/pages/dashboard
mkdir -p lib/presentation/pages/repair
mkdir -p lib/presentation/widgets
mkdir -p lib/data/models
mkdir -p lib/data/repositories

echo "✓ Directories created/verified"
echo ""

# Move auth_provider.dart if it exists
if [ -f "lib/providers/auth_provider.dart" ]; then
    mv "lib/providers/auth_provider.dart" "lib/presentation/providers/auth_provider.dart"
    echo "✓ Moved auth_provider.dart"
else
    echo "ℹ auth_provider.dart not found (may already be moved)"
fi

echo ""
echo "✓ Restructuring complete!"
echo ""
echo "Final structure:"
find lib -type f -o -type d | sort | head -50
