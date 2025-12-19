require "../src/openai"
require "base64"

# Create a client with your API key
client = OpenAI::Client.new(api_key: ENV["OPENAI_API_KEY"])

# Helper to extract file extension from output format
def get_extension(output_format) : String
  case output_format
  when .try(&.png?)  then "png"
  when .try(&.webp?) then "webp"
  when .try(&.jpeg?) then "jpeg"
  else                    "png"
  end
end

# Helper to extract size string for filename
def get_size_string(size) : String
  case size
  when .try(&.n1024_x1024?) then "1024x1024"
  when .try(&.n1024_x1536?) then "1024x1536"
  when .try(&.n1536_x1024?) then "1536x1024"
  else                           "1024x1024"
  end
end

# Helper to save image from response
def save_image(image : OpenAI::Image, filename : String) : Bool
  if url = image.url
    puts "Downloading image from URL..."
    begin
      HTTP::Client.get(url) do |http_response|
        if http_response.success?
          File.write(filename, http_response.body_io)
          puts "Saved to #{filename}"
          return true
        else
          STDERR.puts "Error downloading image: HTTP #{http_response.status_code}"
        end
      end
    rescue ex : Socket::Error | IO::Error
      STDERR.puts "Network error downloading image: #{ex.message}"
    end
  elsif b64 = image.b64_json
    puts "Decoding base64 image..."
    begin
      File.write(filename, Base64.decode(b64))
      puts "Saved to #{filename}"
      return true
    rescue ex : Base64::Error
      STDERR.puts "Error decoding base64: #{ex.message}"
    rescue ex : IO::Error
      STDERR.puts "Error writing file: #{ex.message}"
    end
  else
    puts "No URL or base64 data available"
  end
  false
end

# ============================================
# Example 1: URL response format (default for DALL-E 3)
# ============================================

puts "=" * 50
puts "Example 1: URL response format"
puts "=" * 50

request = OpenAI::CreateImageRequest.new(
  model: "dall-e-3",
  prompt: "A white siamese cat",
  n: 1,
  size: OpenAI::CreateImageRequestSize::N1024X1024
)

puts "Generating image..."

begin
  response = client.create_image(request)

  extension = get_extension(response.output_format)
  size_str = get_size_string(response.size)

  if data = response.data
    data.each_with_index do |image, index|
      filename = "siamese_cat_#{size_str}_#{index}.#{extension}"
      save_image(image, filename)

      if revised = image.revised_prompt
        puts "Revised prompt: #{revised}"
      end
    end
  else
    puts "No images returned in response"
  end
rescue ex : OpenAI::APIError
  STDERR.puts "OpenAI API error: #{ex.message}"
end

# ============================================
# Example 2: Base64 response format
# ============================================

puts
puts "=" * 50
puts "Example 2: Base64 response format"
puts "=" * 50

request_b64 = OpenAI::CreateImageRequest.new(
  model: "dall-e-3",
  prompt: "A white siamese cat playing with yarn",
  n: 1,
  size: OpenAI::CreateImageRequestSize::N1024X1024,
  response_format: OpenAI::CreateImageRequestResponseFormat::B64Json
)

puts "Generating image..."

begin
  response = client.create_image(request_b64)

  extension = get_extension(response.output_format)
  size_str = get_size_string(response.size)

  if data = response.data
    data.each_with_index do |image, index|
      filename = "siamese_cat_yarn_#{size_str}_#{index}.#{extension}"
      save_image(image, filename)

      if revised = image.revised_prompt
        puts "Revised prompt: #{revised}"
      end
    end
  else
    puts "No images returned in response"
  end
rescue ex : OpenAI::APIError
  STDERR.puts "OpenAI API error: #{ex.message}"
end
