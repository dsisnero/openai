# Spec Helper
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "spec"
require "webmock"
require "../../src/openai"

# Test API key for specs
TEST_API_KEY = "sk-test-key-for-specs"

def test_client
  OpenAI::Client.new(api_key: TEST_API_KEY)
end

# Helper to stub OpenAI API responses
def stub_openai(method : String, path : String, response_body : String, status : Int32 = 200)
  WebMock.stub(method.downcase, "https://api.openai.com/v1#{path}")
    .with(headers: {"Authorization" => "Bearer #{TEST_API_KEY}"})
    .to_return(status: status, body: response_body)
end
