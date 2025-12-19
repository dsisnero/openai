# Embeddings API Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Embeddings API" do
  client = test_client

  describe "#create_embedding" do
    it "makes a POST request to /embeddings" do
      response_body = {
        object: "list",
        data:   [
          {
            object:    "embedding",
            embedding: [0.1, 0.2, 0.3, 0.4, 0.5],
            index:     0,
          },
        ],
        model: "text-embedding-3-small",
        usage: {
          prompt_tokens: 5,
          total_tokens:  5,
        },
      }.to_json

      stub_openai("POST", "/embeddings", response_body)

      request = OpenAI::CreateEmbeddingRequest.new(
        model: "text-embedding-3-small",
        input: "The quick brown fox jumps over the lazy dog"
      )

      response = client.create_embedding(request)

      response.object.should eq(OpenAI::CreateEmbeddingResponseObject::List)
      response.model.should eq("text-embedding-3-small")
      response.data.size.should eq(1)
      response.data.first.embedding.size.should eq(5)
      response.data.first.embedding.should eq([0.1_f32, 0.2_f32, 0.3_f32, 0.4_f32, 0.5_f32])
      response.usage.prompt_tokens.should eq(5)
    end
  end
end
