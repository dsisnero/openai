require "../src/openai"
require "../src/openai/providers/deepseek"

# ============================================
# DeepSeek API Examples
# ============================================
#
# DeepSeek provides an OpenAI-compatible API at https://api.deepseek.com
# This example shows two approaches:
#   1. Using the DeepSeek provider (recommended for list_models)
#   2. Using the base OpenAI client with custom base_url
#
# The DeepSeek provider handles API differences like the missing
# `created` field in model responses.

# ============================================
# Example 1: Using DeepSeek Provider (Recommended)
# ============================================

puts "=" * 50
puts "Example 1: Using DeepSeek Provider"
puts "=" * 50

# Create a DeepSeek provider client
provider_client = OpenAI::Providers::DeepSeek::Client.new(
  api_key: ENV["DEEPSEEK_API_KEY"]
)

# List models - this uses the provider's compatible types
puts "\nListing models:"
begin
  models = provider_client.list_models
  models.data.each do |model|
    puts "  - #{model.id} (owned by: #{model.owned_by})"
  end
rescue ex : OpenAI::APIError
  STDERR.puts "API Error: #{ex.message}"
end

# Chat completion works the same
puts "\nChat completion:"
request = OpenAI::CreateChatCompletionRequest.new(model: "deepseek-chat")
  .add_system_message("You are a helpful assistant")
  .add_user_message("Hello, how are you?")

begin
  response = provider_client.create_chat_completion(request)
  puts "Response: #{response.choices.first.message.content}"
rescue ex : OpenAI::APIError
  STDERR.puts "API Error: #{ex.message}"
end

# ============================================
# Example 2: Streaming with DeepSeek Provider
# ============================================

puts
puts "=" * 50
puts "Example 2: Streaming response"
puts "=" * 50

stream_request = OpenAI::CreateChatCompletionRequest.new(model: "deepseek-chat")
  .add_system_message("You are a helpful assistant")
  .add_user_message("Write a short haiku about programming")

stream_request.stream = true

print "Response: "

begin
  provider_client.create_chat_completion_stream(stream_request) do |chunk|
    chunk.choices.each do |choice|
      if content = choice.delta.content
        print content
        STDOUT.flush
      end

      if choice.finish_reason
        puts
        puts "(finished: #{choice.finish_reason})"
      end
    end
  end
rescue ex : OpenAI::APIError
  STDERR.puts "API Error: #{ex.message}"
end

# ============================================
# Example 3: Using Base Client (Alternative)
# ============================================

puts
puts "=" * 50
puts "Example 3: Using base OpenAI client"
puts "=" * 50

# You can also use the base OpenAI client directly.
# This works for most endpoints, but list_models may fail
# due to API differences.

base_client = OpenAI::Client.new(
  api_key: ENV["DEEPSEEK_API_KEY"],
  base_url: "https://api.deepseek.com"
)

# Chat completion works fine with base client
request2 = OpenAI::CreateChatCompletionRequest.new(model: "deepseek-chat")
  .add_user_message("What is 2 + 2?")

begin
  response = base_client.create_chat_completion(request2)
  puts "Response: #{response.choices.first.message.content}"
rescue ex : OpenAI::APIError
  STDERR.puts "API Error: #{ex.message}"
end

# ============================================
# Example 4: Streaming with Usage Stats
# ============================================

puts
puts "=" * 50
puts "Example 4: Streaming with usage stats"
puts "=" * 50

usage_request = OpenAI::CreateChatCompletionRequest.new(model: "deepseek-chat")
  .add_system_message("You are a concise assistant")
  .add_user_message("What is the capital of France?")

usage_request.stream = true
usage_request.stream_options = OpenAI::ChatCompletionStreamOptionsVariant1.new(include_usage: true)

print "Response: "

begin
  provider_client.create_chat_completion_stream(usage_request) do |chunk|
    chunk.choices.each do |choice|
      if content = choice.delta.content
        print content
        STDOUT.flush
      end
    end

    if usage = chunk.usage
      puts
      puts "Usage: #{usage.prompt_tokens} prompt + #{usage.completion_tokens} completion = #{usage.total_tokens} total tokens"
    end
  end
rescue ex : OpenAI::APIError
  STDERR.puts "API Error: #{ex.message}"
end
