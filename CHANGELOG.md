# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Open source repository setup with proper documentation
- CI/CD workflows for testing, linting, and security scanning
- Release automation with version management
- Comprehensive contributing guidelines
- Issue and pull request templates

## [0.1.0] - 2025-12-18

### Added
- Initial release of OpenAI Crystal client
- Full coverage of OpenAI API (2480 types, 220 endpoints)
- Type-safe request and response objects with JSON serialization
- Server-Sent Events (SSE) streaming support for chat completions
- Multipart form data support for file uploads
- Comprehensive error handling with typed exceptions
- Provider extension system for OpenAI-compatible APIs (DeepSeek, Groq, etc.)
- Auto-generated from OpenAPI spec v2.3.0

### Features
- Chat completions with streaming support
- Image generation and editing
- Audio transcription and translation
- Embeddings
- File upload and management
- Model fine-tuning
- Assistants API
- Vector stores for RAG
- Batch processing
- Model evaluations

### Provider Support
- DeepSeek provider implementation
- Extensible provider system for other OpenAI-compatible APIs

### Development
- Auto-generation from OpenAPI specification
- Comprehensive test suite
- Example code for all major features
- Build script for regenerating client from spec