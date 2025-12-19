# Contributing to OpenAI Crystal Client

Thank you for your interest in contributing to the OpenAI Crystal Client! This document provides guidelines and instructions for contributing.

## Code of Conduct

Please read and follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues to avoid duplicates.

**How to Submit a Good Bug Report:**

1. **Use a clear and descriptive title**
2. **Describe the exact steps to reproduce the problem**
3. **Provide specific examples** (code snippets, error messages, screenshots)
4. **Describe the expected behavior**
5. **Include environment details** (Crystal version, OS, etc.)

### Suggesting Enhancements

Enhancement suggestions are welcome! When suggesting an enhancement:

1. **Use a clear and descriptive title**
2. **Provide a detailed description** of the proposed functionality
3. **Explain why this enhancement would be useful**
4. **Include examples** of how the feature would be used

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

## Development Setup

### Prerequisites

- Crystal 1.18.2 or higher
- Git

### Installation

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/openai.git
cd openai

# Install dependencies
shards install
```

### Running Tests

```bash
# Run all tests
crystal spec

# Run specific test file
crystal spec spec/openai/types/chat_spec.cr
```

### Code Style

- Follow Crystal's official coding conventions
- Run `crystal tool format` before committing
- Keep lines under 120 characters when possible
- Use meaningful variable and method names

### Project Structure

```
src/openai/
  client.cr       # Main HTTP client (generated)
  types.cr        # All generated types (2480+)
  error.cr        # Error hierarchy (generated)
  multipart.cr    # Multipart form encoding (generated)
  streaming.cr    # SSE streaming support (generated)
  api/            # API methods by category (generated)
  types/          # Type references by category (generated)
  providers/      # Provider extensions (manually maintained)

build.cr          # Code generator
openapi.documented.yml  # OpenAPI specification
```

## Adding a New Provider

To add support for another OpenAI-compatible API:

1. **Create a provider file** in `src/openai/providers/`
2. **Extend the base types** only where they differ from OpenAI
3. **Create a client class** that inherits from `OpenAI::Client`
4. **Add an example** in `examples/`
5. **Document the differences** in the README

Example provider structure:

```crystal
module OpenAI
  module Providers
    module YourProvider
      BASE_URL = "https://api.yourprovider.com/v1"

      # Override types that differ from OpenAI
      class Model
        include JSON::Serializable
        # ... custom fields
      end

      class Client < OpenAI::Client
        def initialize(api_key: String = ENV["YOUR_PROVIDER_API_KEY"]? || "", base_url: String = BASE_URL)
          super(api_key: api_key, base_url: base_url)
        end

        # Override methods that need different return types
        def list_models : ListModelsResponse
          # ... custom implementation
        end
      end
    end
  end
end
```

## Regenerating the Client

The client is auto-generated from the OpenAPI specification. To regenerate:

```bash
# Quick rebuild
crystal run build.cr

# Full rebuild with validation
rm -rf src/openai/api src/openai/types src/openai/client.cr src/openai/error.cr \
       src/openai/multipart.cr src/openai/streaming.cr src/openai/types.cr
rm -rf spec/openai
crystal run build.cr
crystal tool format src/openai/ spec/
crystal build src/openai.cr --no-codegen
crystal spec
```

## Commit Messages

- Use the present tense ("Add feature" not "Added feature")
- Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit the first line to 72 characters
- Reference issues and pull requests after the first line

Example:
```
Add support for DeepSeek provider

- Implement DeepSeek-specific types
- Add example usage
- Update documentation

Closes #123
```

## Questions?

If you have questions about contributing, please:
- Check the [README](README.md) for documentation
- Search existing issues and discussions
- Create a new discussion if your question isn't covered

Thank you for contributing to the OpenAI Crystal Client! 🎉