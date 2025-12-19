# Implement JSON-Schema support for tool/function calling parameters

## Problem

The current OpenAI Crystal client has incomplete support for tool/function calling. The `FunctionParameters` class is empty, preventing proper JSON Schema definition for function parameters as required by the OpenAI API.

## Current State

- `FunctionParameters` class exists but is empty
- No JSON Schema validation for function parameters
- Limited tool/function calling capabilities

## Proposed Solution

1. **Add `json-schema` shard dependency** to enable JSON Schema support
2. **Update `FunctionParameters` class** to accept and validate JSON Schema objects
3. **Add helper methods** for common schema patterns (string, number, object, etc.)
4. **Create examples** showing proper tool usage with schema validation

## Benefits

- Full compliance with OpenAI function calling API
- Type-safe tool definitions
- Better developer experience with builder methods
- Support for complex parameter schemas

## Implementation Details

See `ISSUE_JSON_SCHEMA_TOOLS.md` for comprehensive implementation plan.

## Priority: Medium-High
## Estimated Effort: 5-7 days
## Impact: High (enables key OpenAI API feature)