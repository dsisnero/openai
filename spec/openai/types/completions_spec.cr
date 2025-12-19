# Completions Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Completions Types" do
  describe OpenAI::CompletionUsage do
    it "can be instantiated with defaults" do
      instance = OpenAI::CompletionUsage.new
      instance.should be_a(OpenAI::CompletionUsage)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CompletionUsage.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CompletionUsageCompletionTokensDetails do
    it "can be instantiated with defaults" do
      instance = OpenAI::CompletionUsageCompletionTokensDetails.new
      instance.should be_a(OpenAI::CompletionUsageCompletionTokensDetails)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CompletionUsageCompletionTokensDetails.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CompletionUsagePromptTokensDetails do
    it "can be instantiated with defaults" do
      instance = OpenAI::CompletionUsagePromptTokensDetails.new
      instance.should be_a(OpenAI::CompletionUsagePromptTokensDetails)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CompletionUsagePromptTokensDetails.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateCompletionRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateCompletionRequest.new
      instance.should be_a(OpenAI::CreateCompletionRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateCompletionRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateCompletionRequestModel do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateCompletionRequestModelEnum2 do
    it "has enum values" do
      OpenAI::CreateCompletionRequestModelEnum2.values.size.should be > 0
    end
  end

  describe OpenAI::CreateCompletionRequestPrompt do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateCompletionResponse do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateCompletionResponse.new
      instance.should be_a(OpenAI::CreateCompletionResponse)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateCompletionResponse.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateCompletionResponseChoicesItem do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateCompletionResponseChoicesItem.new
      instance.should be_a(OpenAI::CreateCompletionResponseChoicesItem)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateCompletionResponseChoicesItem.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateCompletionResponseChoicesItemFinishReason do
    it "has enum values" do
      OpenAI::CreateCompletionResponseChoicesItemFinishReason.values.size.should be > 0
    end
  end
end
