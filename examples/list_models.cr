require "../src/openai"
require "../src/openai/providers/deepseek"

# ============================================
# Example 1: Listing OpenAI models
# ============================================

puts "=" * 50
puts "Example 1: Listing OpenAI models"
puts "=" * 50

# Create a client with your OpenAI API key
openai_client = OpenAI::Client.new(api_key: ENV["OPENAI_API_KEY"])

begin
  puts "Fetching OpenAI models..."
  response = openai_client.list_models

  puts "Total models: #{response.data.size}"
  puts

  # Display models in a table format
  puts "ID".ljust(35) + "Created".ljust(20) + "Owned By"
  puts "-" * 75

  response.data.sort_by(&.id).first(20).each do |model|
    created_time = Time.unix(model.created)
    puts "#{model.id.ljust(35)}#{created_time.to_s("%Y-%m-%d %H:%M").ljust(20)}#{model.owned_by}"
  end

  if response.data.size > 20
    puts "... and #{response.data.size - 20} more models"
  end

  # Show some statistics
  puts
  puts "Model statistics:"
  puts "- GPT models: #{response.data.count(&.id.includes?("gpt"))}"
  puts "- DALL-E models: #{response.data.count(&.id.includes?("dall-e"))}"
  puts "- Whisper models: #{response.data.count(&.id.includes?("whisper"))}"
  puts "- Embedding models: #{response.data.count { |m| m.id.includes?("embedding") || m.id.includes?("text-embedding") }}"
rescue ex : OpenAI::APIError
  STDERR.puts "OpenAI API Error: #{ex.message}"
rescue ex : KeyError
  STDERR.puts "Please set OPENAI_API_KEY environment variable"
end

# ============================================
# Example 2: Listing DeepSeek models (using Provider)
# ============================================

puts
puts "=" * 50
puts "Example 2: Listing DeepSeek models (using Provider)"
puts "=" * 50

# Use the DeepSeek provider - handles API differences like missing 'created' field
deepseek_client = OpenAI::Providers::DeepSeek::Client.new(
  api_key: ENV["DEEPSEEK_API_KEY"]
)

begin
  puts "Fetching DeepSeek models..."
  response = deepseek_client.list_models

  puts "Total models: #{response.data.size}"
  puts

  # Display models in a table format
  puts "ID".ljust(35) + "Owned By"
  puts "-" * 55

  response.data.each do |model|
    # Note: DeepSeek doesn't return 'created' field
    puts "#{model.id.ljust(35)}#{model.owned_by}"
  end

  # Show available DeepSeek models
  puts
  puts "Available DeepSeek models:"
  response.data.each do |model|
    puts "- #{model.id}"
  end
rescue ex : OpenAI::APIError
  STDERR.puts "DeepSeek API Error: #{ex.message}"
rescue ex : KeyError
  STDERR.puts "Please set DEEPSEEK_API_KEY environment variable"
end

# ============================================
# Example 3: Retrieving specific model details
# ============================================

puts
puts "=" * 50
puts "Example 3: Retrieving specific model details"
puts "=" * 50

begin
  # Try to retrieve a specific model from OpenAI
  model_id = "gpt-4o"
  puts "Retrieving details for model: #{model_id}"

  model = openai_client.retrieve_model(model_id)

  puts "Model ID: #{model.id}"
  puts "Created: #{Time.unix(model.created)}"
  puts "Object type: #{model.object}"
  puts "Owned by: #{model.owned_by}"
rescue ex : OpenAI::APIError
  STDERR.puts "Error retrieving model: #{ex.message}"
end

# ============================================
# Example 4: Filtering and searching models
# ============================================

puts
puts "=" * 50
puts "Example 4: Filtering and searching models"
puts "=" * 50

begin
  puts "Searching for models containing 'gpt-4'..."

  response = openai_client.list_models

  gpt4_models = response.data.select(&.id.includes?("gpt-4"))

  if gpt4_models.empty?
    puts "No GPT-4 models found"
  else
    puts "Found #{gpt4_models.size} GPT-4 models:"
    gpt4_models.sort_by(&.id).each do |model|
      puts "- #{model.id} (created: #{Time.unix(model.created).to_s("%Y-%m-%d")})"
    end
  end

  puts
  puts "Searching for the latest model..."

  latest_model = response.data.max_by(&.created)

  if latest_model
    puts "Latest model: #{latest_model.id}"
    puts "Created: #{Time.unix(latest_model.created)}"
  end
rescue ex : OpenAI::APIError
  STDERR.puts "Error: #{ex.message}"
end

# ============================================
# Example 5: Using with other OpenAI-compatible APIs
# ============================================

puts
puts "=" * 50
puts "Example 5: Using with other OpenAI-compatible APIs"
puts "=" * 50

puts <<-INFO
This library can work with any OpenAI-compatible API:

1. Using Providers (Recommended for APIs with differences):

   # DeepSeek - handles missing 'created' field
   require "openai/providers/deepseek"
   client = OpenAI::Providers::DeepSeek::Client.new(
     api_key: ENV["DEEPSEEK_API_KEY"]
   )

2. Using base client (when API is fully compatible):

   # Groq
   client = OpenAI::Client.new(
     api_key: ENV["GROQ_API_KEY"],
     base_url: "https://api.groq.com/openai/v1"
   )

   # Together AI
   client = OpenAI::Client.new(
     api_key: ENV["TOGETHER_API_KEY"],
     base_url: "https://api.together.xyz/v1"
   )

   # Local models (Ollama, LM Studio, etc.)
   client = OpenAI::Client.new(
     api_key: "not-needed",
     base_url: "http://localhost:11434/v1"
   )

See README.md for how to create custom providers for APIs
that have specific differences from the OpenAI spec.
INFO
