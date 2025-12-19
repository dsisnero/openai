# Issue: Add JSON-Schema Shard Support for Tool/Function Calling

## Problem Statement

The current OpenAI Crystal client has limited support for tool/function calling. The `FunctionParameters` class is currently empty, which means:

1. **No JSON Schema validation**: Function parameters can't be properly defined with schemas
2. **Limited tool support**: Users can't define complex function signatures with typed parameters
3. **Missing OpenAI API compliance**: The OpenAI API expects JSON Schema objects for function parameters

## Current State

### Existing Types
- `ChatCompletionTool`: Represents a tool that can be called by the model
- `FunctionObject`: Contains function name, description, and parameters
- `FunctionParameters`: **Currently empty class** - should be a JSON Schema object

### Example of Current Limitation
```crystal
# Currently, you can't properly define function parameters:
tool = OpenAI::ChatCompletionTool.new(
  type_value: OpenAI::ChatCompletionToolType::Function,
  function: OpenAI::FunctionObject.new(
    name: "get_weather",
    description: "Get the current weather in a location",
    parameters: OpenAI::FunctionParameters.new  # Empty - no schema support!
  )
)
```

## Proposed Solution

### 1. Add JSON-Schema Shard Dependency

Add the `json-schema` shard to `shard.yml`:

```yaml
dependencies:
  json-schema:
    github: imdrasil/json-schema.cr
    version: ~> 0.3.0
```

### 2. Update FunctionParameters Implementation

Replace the empty `FunctionParameters` class with proper JSON Schema support:

```crystal
class FunctionParameters
  include JSON::Serializable
  
  # Store the JSON Schema as a Hash or use json-schema types
  property schema : JSON::Any | Hash(String, JSON::Any) | JSONSchema::Schema
  
  def initialize(@schema : JSON::Any = JSON::Any.new({} of String => JSON::Any))
  end
  
  # Helper methods for common schema patterns
  def self.string_param(name : String, description : String? = nil, required : Bool = true)
    # ...
  end
  
  def self.number_param(name : String, description : String? = nil, required : Bool = true)
    # ...
  end
  
  # etc.
end
```

### 3. Add Builder/Helper Methods

Create a `ToolBuilder` module or extend existing classes with helper methods:

```crystal
module OpenAI::ToolHelpers
  def self.create_function_tool(name : String, description : String, parameters : Hash | JSON::Any)
    ChatCompletionTool.new(
      type_value: ChatCompletionToolType::Function,
      function: FunctionObject.new(
        name: name,
        description: description,
        parameters: FunctionParameters.new(parameters)
      )
    )
  end
  
  # Schema builders
  def self.object_schema(properties : Hash, required : Array(String) = [] of String)
    {
      "type" => "object",
      "properties" => properties,
      "required" => required
    }
  end
  
  def self.string_schema(description : String? = nil, enum : Array(String)? = nil)
    schema = {"type" => "string"}
    schema["description"] = description if description
    schema["enum"] = enum if enum
    schema
  end
end
```

### 4. Update Code Generator

Modify `build.cr` to generate proper `FunctionParameters` handling:

```crystal
# In build.cr, update the type generation for FunctionParameters
# to use JSON::Any instead of empty class
```

## Use Cases

### Example 1: Simple Weather Function
```crystal
weather_tool = OpenAI::ToolHelpers.create_function_tool(
  name: "get_weather",
  description: "Get current weather for a location",
  parameters: OpenAI::ToolHelpers.object_schema(
    properties: {
      "location" => OpenAI::ToolHelpers.string_schema("City and state, e.g. San Francisco, CA"),
      "unit" => OpenAI::ToolHelpers.string_schema("Temperature unit", ["celsius", "fahrenheit"])
    },
    required: ["location"]
  )
)
```

### Example 2: Calculator Function
```crystal
calc_tool = OpenAI::ToolHelpers.create_function_tool(
  name: "calculate",
  description: "Perform mathematical calculations",
  parameters: {
    "type" => "object",
    "properties" => {
      "expression" => {"type" => "string", "description" => "Mathematical expression to evaluate"},
      "precision" => {"type" => "integer", "description" => "Decimal precision", "minimum" => 0, "maximum" => 10}
    },
    "required" => ["expression"]
  }
)
```

### Example 3: Complete Chat with Tools
```crystal
request = OpenAI::CreateChatCompletionRequest.new(model: "gpt-4o")
  .add_system_message("You are a helpful assistant with access to tools.")
  .add_user_message("What's the weather in Tokyo?")
  .add_tool(weather_tool)
  .set_tool_choice("auto")  # or "required" or specific tool

response = client.create_chat_completion(request)
```

## Benefits

1. **Full OpenAI API Compliance**: Proper JSON Schema support for function parameters
2. **Type Safety**: Better validation of tool definitions
3. **Developer Experience**: Easy-to-use builder methods
4. **Flexibility**: Support for complex nested schemas
5. **Validation**: Optional JSON Schema validation of parameters

## Implementation Steps

1. **Research Phase** (1-2 days)
   - Evaluate `json-schema.cr` shard compatibility
   - Test integration with existing codebase
   - Check for any breaking changes

2. **Core Implementation** (2-3 days)
   - Add shard dependency
   - Update `FunctionParameters` class
   - Add helper/builder methods
   - Update code generator if needed

3. **Testing & Documentation** (1-2 days)
   - Add unit tests for tool creation
   - Create comprehensive examples
   - Update README with tool usage guide
   - Test with real OpenAI API calls

4. **Optional Enhancements** (1-2 days)
   - Add schema validation helpers
   - Create DSL for tool definition
   - Add support for tool call responses

## Dependencies

- `json-schema.cr` shard (MIT licensed, actively maintained)
- No breaking changes to existing API
- Backward compatible - existing code continues to work

## Related Issues

- Better tool call response handling
- Streaming with tool calls
- Assistant API tool integration
- Provider-specific tool support (DeepSeek, etc.)

## Success Metrics

- [ ] Function parameters accept JSON Schema objects
- [ ] Helper methods for common schema patterns
- [ ] Working examples in documentation
- [ ] Unit tests for tool creation and validation
- [ ] No breaking changes to existing API

## Notes

The current empty `FunctionParameters` class suggests this was a placeholder. The OpenAPI spec clearly indicates it should be a JSON Schema object. This implementation would bring the client to full compliance with OpenAI's function calling API.

**Priority**: Medium-High (enables important OpenAI API feature)
**Estimated Effort**: 5-7 days
**Impact**: High (enables tool/function calling capabilities)