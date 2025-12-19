require "http/client"

# Test DeepSeek API directly
api_key = ENV["DEEPSEEK_API_KEY"]? || ""

if api_key.empty?
  puts "DEEPSEEK_API_KEY environment variable not set"
  exit 1
end

# Make a direct HTTP request to see the raw response
client = HTTP::Client.new("api.deepseek.com", tls: true)
headers = HTTP::Headers{
  "Authorization" => "Bearer #{api_key}",
  "Content-Type"  => "application/json",
}

response = client.get("/v1/models", headers: headers)
puts "Status: #{response.status}"
puts "Headers: #{response.headers}"
puts "\nResponse body:"
puts response.body
