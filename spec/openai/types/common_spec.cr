# Common Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Common Types" do
  describe OpenAI::AdminApiKey do
    it "can be instantiated with defaults" do
      instance = OpenAI::AdminApiKey.new
      instance.should be_a(OpenAI::AdminApiKey)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AdminApiKey.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AdminApiKeyLastUsedAt do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AdminApiKeyOwner do
    it "can be instantiated with defaults" do
      instance = OpenAI::AdminApiKeyOwner.new
      instance.should be_a(OpenAI::AdminApiKeyOwner)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AdminApiKeyOwner.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ApiKeyList do
    it "can be instantiated with defaults" do
      instance = OpenAI::ApiKeyList.new
      instance.should be_a(OpenAI::ApiKeyList)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ApiKeyList.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssignedRoleDetails do
    it "can be instantiated with defaults" do
      instance = OpenAI::AssignedRoleDetails.new
      instance.should be_a(OpenAI::AssignedRoleDetails)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AssignedRoleDetails.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssignedRoleDetailsDescription do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssignedRoleDetailsCreatedAt do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssignedRoleDetailsUpdatedAt do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssignedRoleDetailsCreatedBy do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssignedRoleDetailsCreatedByUserObj do
    it "is defined" do
      true.should be_true
    end
  end
end
