# Embeddings Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Embeddings Types" do
  describe OpenAI::CreateEmbeddingRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEmbeddingRequest.new
      instance.should be_a(OpenAI::CreateEmbeddingRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEmbeddingRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEmbeddingRequestInput do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateEmbeddingRequestModel do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateEmbeddingRequestModelEnum2 do
    it "has enum values" do
      OpenAI::CreateEmbeddingRequestModelEnum2.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEmbeddingRequestEncodingFormat do
    it "has enum values" do
      OpenAI::CreateEmbeddingRequestEncodingFormat.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEmbeddingResponse do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEmbeddingResponse.new
      instance.should be_a(OpenAI::CreateEmbeddingResponse)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEmbeddingResponse.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEmbeddingResponseObject do
    it "has enum values" do
      OpenAI::CreateEmbeddingResponseObject.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEmbeddingResponseUsage do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEmbeddingResponseUsage.new
      instance.should be_a(OpenAI::CreateEmbeddingResponseUsage)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEmbeddingResponseUsage.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::Embedding do
    it "can be instantiated with defaults" do
      instance = OpenAI::Embedding.new
      instance.should be_a(OpenAI::Embedding)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::Embedding.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::EmbeddingObject do
    it "has enum values" do
      OpenAI::EmbeddingObject.values.size.should be > 0
    end
  end
end
