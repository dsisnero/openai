require "../src/openai"

# Example demonstrating tool/function calling with JSON Schema support
# This shows the current issue and how to fix it

# Current issue: FunctionParameters is empty and doesn't support JSON Schema
# This example shows what we want to achieve

# Define a simple addition tool
addition_tool = OpenAI::ChatCompletionTool.new(
  function: OpenAI::FunctionObject.new(
    name: "add_numbers",
    description: "Add two numbers together",
    # Currently, parameters is empty and doesn't support JSON Schema
    parameters: OpenAI::FunctionParameters.new
  )
)

puts "Current tool structure:"
puts "Tool type: #{addition_tool.type_value}"
puts "Function name: #{addition_tool.function.name}"
puts "Function description: #{addition_tool.function.description}"
puts "Parameters class: #{addition_tool.function.parameters.class}"
puts "Parameters value: #{addition_tool.function.parameters.inspect}"

# What we want to achieve:
# The parameters should be a JSON Schema object that defines:
# - type: "object"
# - properties: { "a": { "type": "number" }, "b": { "type": "number" } }
# - required: ["a", "b"]

# Example of what the JSON Schema should look like:
desired_schema = {
  "type"       => "object",
  "properties" => {
    "a" => {"type" => "number", "description" => "First number to add"},
    "b" => {"type" => "number", "description" => "Second number to add"},
  },
  "required" => ["a", "b"],
}

puts "\nDesired JSON Schema for addition tool:"
puts desired_schema.to_json

# To fix this, we need to:
# 1. Add JSON Schema shard dependency
# 2. Update FunctionParameters to support JSON Schema
# 3. Create proper serialization/deserialization

puts "\n---"
puts "Implementation steps:"
puts "1. Add 'json-schema' shard to shard.yml"
puts "2. Update FunctionParameters class to include JSON Schema support"
puts "3. Create examples showing proper tool calling usage"
puts "4. Add tests for tool calling functionality"
