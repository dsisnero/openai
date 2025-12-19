require "../src/openai"

# Create a client with your API key
client = OpenAI::Client.new(api_key: ENV["OPENAI_API_KEY"])

# ===========================================
# Example 1: Using helper methods (recommended)
# ===========================================

request = OpenAI::CreateChatCompletionRequest.new(model: "gpt-4o")
  .add_system_message("You are a helpful assistant")
  .add_user_message("Hello, how are you?")

response = client.create_chat_completion(request)
puts "Response: #{response.choices.first.message.content}"

# ===========================================
# Example 2: Using ChatMessages module
# ===========================================

request2 = OpenAI::CreateChatCompletionRequest.new(
  model: "gpt-4o",
  messages: [
    OpenAI::ChatMessages.system("You are a helpful assistant"),
    OpenAI::ChatMessages.user("What is 2 + 2?"),
  ] of OpenAI::ChatCompletionRequestMessage
)

response2 = client.create_chat_completion(request2)
puts "Response: #{response2.choices.first.message.content}"

# ===========================================
# Example 3: Parsing messages from JSON
# ===========================================

json_messages = %([
  {"role": "system", "content": "You are a helpful assistant"},
  {"role": "user", "content": "Hi there!"}
])

request3 = OpenAI::CreateChatCompletionRequest.new(model: "gpt-4o")
  .add_messages_from_json(json_messages)

response3 = client.create_chat_completion(request3)
puts "Response: #{response3.choices.first.message.content}"

# ===========================================
# Example 4: Building a conversation
# ===========================================

request4 = OpenAI::CreateChatCompletionRequest.new(model: "gpt-4o")
  .add_system_message("You are a math tutor")
  .add_user_message("What is the derivative of x^2?")
  .add_assistant_message("The derivative of x² is 2x.")
  .add_user_message("And what about x^3?")

response4 = client.create_chat_completion(request4)
puts "Response: #{response4.choices.first.message.content}"
