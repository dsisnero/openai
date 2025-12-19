# VectorStores Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI VectorStores Types" do
  describe OpenAI::CreateVectorStoreRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateVectorStoreRequest.new
      instance.should be_a(OpenAI::CreateVectorStoreRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateVectorStoreRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::DeleteVectorStoreResponse do
    it "can be instantiated with defaults" do
      instance = OpenAI::DeleteVectorStoreResponse.new
      instance.should be_a(OpenAI::DeleteVectorStoreResponse)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::DeleteVectorStoreResponse.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::DeleteVectorStoreResponseObject do
    it "has enum values" do
      OpenAI::DeleteVectorStoreResponseObject.values.size.should be > 0
    end
  end

  describe OpenAI::ListVectorStoresResponse do
    it "can be instantiated with defaults" do
      instance = OpenAI::ListVectorStoresResponse.new
      instance.should be_a(OpenAI::ListVectorStoresResponse)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ListVectorStoresResponse.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::UpdateVectorStoreRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::UpdateVectorStoreRequest.new
      instance.should be_a(OpenAI::UpdateVectorStoreRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::UpdateVectorStoreRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::UpdateVectorStoreRequestExpiresAfter do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::UsageVectorStoresResult do
    it "can be instantiated with defaults" do
      instance = OpenAI::UsageVectorStoresResult.new
      instance.should be_a(OpenAI::UsageVectorStoresResult)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::UsageVectorStoresResult.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::UsageVectorStoresResultObject do
    it "has enum values" do
      OpenAI::UsageVectorStoresResultObject.values.size.should be > 0
    end
  end

  describe OpenAI::UsageVectorStoresResultProjectId do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::VectorStoreExpirationAfter do
    it "can be instantiated with defaults" do
      instance = OpenAI::VectorStoreExpirationAfter.new
      instance.should be_a(OpenAI::VectorStoreExpirationAfter)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::VectorStoreExpirationAfter.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
