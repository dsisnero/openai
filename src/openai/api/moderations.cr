# Moderations API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Moderations API ===

    # Create moderation
    # Classifies if text and/or image inputs are potentially harmful. Learn
    # more in the [moderation guide](https://platform.openai.com/docs/guides/moderation).
    def create_moderation(request_body : CreateModerationRequest) : CreateModerationResponse
      path = "/moderations"
      response = request("POST", path, body: request_body.to_json)
      CreateModerationResponse.from_json(response.body)
    end
  end
end
