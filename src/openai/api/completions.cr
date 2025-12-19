# Completions API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Completions API ===

    # Create completion
    # Creates a completion for the provided prompt and parameters.
    def create_completion(request_body : CreateCompletionRequest) : CreateCompletionResponse
      path = "/completions"
      response = request("POST", path, body: request_body.to_json)
      CreateCompletionResponse.from_json(response.body)
    end
  end
end
