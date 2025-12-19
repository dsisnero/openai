require "../src/openai"

# Example demonstrating tool/function calling with JSON Schema support
# This shows how to properly define function parameters using JSON Schema

# Define a simple addition tool with proper JSON Schema parameters
addition_tool = OpenAI::ChatCompletionTool.new(
  function: OpenAI::FunctionObject.new(
    name: "add_numbers",
    description: "Add two numbers together",
    parameters: OpenAI::FunctionParameters.new(
      type: "object",
      properties: {
        "a" => JSON.parse({
          "type"        => "number",
          "description" => "First number to add",
        }.to_json),
        "b" => JSON.parse({
          "type"        => "number",
          "description" => "Second number to add",
        }.to_json),
      },
      required: ["a", "b"],
      title: "Addition Parameters",
      description: "Parameters for adding two numbers"
    )
  )
)

puts "Tool with JSON Schema parameters:"
puts "Tool type: #{addition_tool.type_value}"
puts "Function name: #{addition_tool.function.name}"
puts "Function description: #{addition_tool.function.description}"
puts "Parameters type: #{addition_tool.function.parameters.try(&.type)}"
puts "Parameters properties: #{addition_tool.function.parameters.try(&.properties)}"
puts "Parameters required: #{addition_tool.function.parameters.try(&.required)}"

# Example with more complex schema (weather lookup tool)
weather_tool = OpenAI::ChatCompletionTool.new(
  function: OpenAI::FunctionObject.new(
    name: "get_weather",
    description: "Get current weather for a location",
    parameters: OpenAI::FunctionParameters.new(
      type: "object",
      properties: {
        "location" => JSON.parse({
          "type"        => "string",
          "description" => "City and state, e.g. San Francisco, CA",
        }.to_json),
        "unit" => JSON.parse({
          "type"        => "string",
          "enum"        => ["celsius", "fahrenheit"],
          "description" => "Temperature unit",
          "default"     => "celsius",
        }.to_json),
        "forecast_days" => JSON.parse({
          "type"        => "integer",
          "minimum"     => 1,
          "maximum"     => 7,
          "description" => "Number of forecast days to return",
        }.to_json),
      },
      required: ["location"],
      title: "Weather Parameters",
      description: "Parameters for getting weather information"
    )
  )
)

puts "\nWeather tool with enum and constraints:"
puts "Function name: #{weather_tool.function.name}"
puts "Parameters properties: #{weather_tool.function.parameters.try(&.properties)}"

# Example showing how to serialize the tool to JSON (as it would be sent to OpenAI API)
puts "\nSerialized addition tool JSON:"
puts addition_tool.to_json

# Example of what a tool call response might look like
puts "\n---"
puts "Example tool call response structure:"
puts %({
  "id": "chatcmpl-123",
  "object": "chat.completion",
  "created": 1677652288,
  "model": "gpt-3.5-turbo-0613",
  "choices": [{
    "index": 0,
    "message": {
      "role": "assistant",
      "content": null,
      "tool_calls": [{
        "id": "call_abc123",
        "type": "function",
        "function": {
          "name": "add_numbers",
          "arguments": "{\\"a\\": 5, \\"b\\": 3}"
        }
      }]
    },
    "finish_reason": "tool_calls"
  }],
  "usage": {
    "prompt_tokens": 82,
    "completion_tokens": 17,
    "total_tokens": 99
  }
})

puts "\n---"
puts "Next steps for implementation:"
puts "1. Install dependencies: shards install"
puts "2. Integrate json-schema shard for automatic schema generation from Crystal types"
puts "3. Add helper methods to generate FunctionParameters from Crystal classes"
puts "4. Create examples showing real tool calling with the OpenAI API"
puts "5. Add tests for tool calling functionality"
