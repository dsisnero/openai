# Embeddings API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Embeddings API ===

    # Create embeddings
    # Creates an embedding vector representing the input text.
    def create_embedding(request_body : CreateEmbeddingRequest) : CreateEmbeddingResponse
      path = "/embeddings"
      response = request("POST", path, body: request_body.to_json)
      CreateEmbeddingResponse.from_json(response.body)
    end
  end
end
