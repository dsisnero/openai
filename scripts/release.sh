#!/bin/bash

# Release script for OpenAI Crystal Client
# Usage: ./scripts/release.sh [patch|minor|major|version]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get current version from shard.yml
CURRENT_VERSION=$(grep '^version:' shard.yml | cut -d' ' -f2 | tr -d '"')
echo -e "${GREEN}Current version: ${CURRENT_VERSION}${NC}"

# Parse command line argument
if [ $# -eq 0 ]; then
    echo -e "${RED}Usage: $0 [patch|minor|major|version]${NC}"
    echo "  patch: bump patch version (0.1.0 -> 0.1.1)"
    echo "  minor: bump minor version (0.1.0 -> 0.2.0)"
    echo "  major: bump major version (0.1.0 -> 1.0.0)"
    echo "  version: specify exact version (e.g., 0.2.0)"
    exit 1
fi

# Calculate new version
case $1 in
    patch)
        IFS='.' read -r major minor patch <<< "$CURRENT_VERSION"
        NEW_VERSION="$major.$minor.$((patch + 1))"
        ;;
    minor)
        IFS='.' read -r major minor patch <<< "$CURRENT_VERSION"
        NEW_VERSION="$major.$((minor + 1)).0"
        ;;
    major)
        IFS='.' read -r major minor patch <<< "$CURRENT_VERSION"
        NEW_VERSION="$((major + 1)).0.0"
        ;;
    *)
        # Check if argument is a valid version
        if [[ $1 =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
            NEW_VERSION="$1"
        else
            echo -e "${RED}Invalid version: $1${NC}"
            echo "Version must be in format X.Y.Z"
            exit 1
        fi
        ;;
esac

echo -e "${GREEN}New version: ${NEW_VERSION}${NC}"

# Confirm release
read -p "Create release v${NEW_VERSION}? [y/N] " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Release cancelled${NC}"
    exit 0
fi

# Run tests
echo -e "${GREEN}Running tests...${NC}"
crystal spec

# Update version in shard.yml
echo -e "${GREEN}Updating shard.yml...${NC}"
sed -i '' "s/^version: .*/version: ${NEW_VERSION}/" shard.yml

# Update CHANGELOG.md
echo -e "${GREEN}Updating CHANGELOG.md...${NC}"
TODAY=$(date +'%Y-%m-%d')
sed -i '' "s/^## \[Unreleased\]/## [Unreleased]\n\n## [${NEW_VERSION}] - ${TODAY}/" CHANGELOG.md

# Create git tag
echo -e "${GREEN}Creating git tag v${NEW_VERSION}...${NC}"
git add shard.yml CHANGELOG.md
git commit -m "Release v${NEW_VERSION}"
git tag -a "v${NEW_VERSION}" -m "Release v${NEW_VERSION}"

echo -e "${GREEN}Release v${NEW_VERSION} prepared!${NC}"
echo "To publish:"
echo "  1. git push origin main"
echo "  2. git push origin v${NEW_VERSION}"
echo ""
echo "The GitHub Actions workflow will automatically create a release."