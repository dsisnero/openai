# Moderations Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Moderations Types" do
  describe OpenAI::CreateModerationRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateModerationRequest.new
      instance.should be_a(OpenAI::CreateModerationRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateModerationRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateModerationRequestInput do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateModerationRequestModel do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateModerationRequestModelEnum2 do
    it "has enum values" do
      OpenAI::CreateModerationRequestModelEnum2.values.size.should be > 0
    end
  end

  describe OpenAI::CreateModerationResponse do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateModerationResponse.new
      instance.should be_a(OpenAI::CreateModerationResponse)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateModerationResponse.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateModerationResponseResultsItem do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateModerationResponseResultsItem.new
      instance.should be_a(OpenAI::CreateModerationResponseResultsItem)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateModerationResponseResultsItem.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateModerationResponseResultsItemCategories do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateModerationResponseResultsItemCategories.new
      instance.should be_a(OpenAI::CreateModerationResponseResultsItemCategories)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateModerationResponseResultsItemCategories.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateModerationResponseResultsItemCategoriesIllicit do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateModerationResponseResultsItemCategoriesIllicitViolent do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateModerationResponseResultsItemCategoryScores do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateModerationResponseResultsItemCategoryScores.new
      instance.should be_a(OpenAI::CreateModerationResponseResultsItemCategoryScores)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateModerationResponseResultsItemCategoryScores.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
