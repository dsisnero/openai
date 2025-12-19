#!/bin/bash

# Generate documentation for OpenAI Crystal Client

set -e

echo "Generating documentation..."

# Create docs directory if it doesn't exist
mkdir -p docs/api

# Generate Crystal API documentation
echo "Generating Crystal API documentation..."
crystal docs src/openai.cr -o docs/api

# Copy documentation files
echo "Copying documentation files..."
cp docs/index.md docs/README.md 2>/dev/null || true

echo "Documentation generated in docs/"
echo "Open docs/api/index.html to view API documentation"