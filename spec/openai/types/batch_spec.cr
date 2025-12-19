# Batch Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Batch Types" do
  describe OpenAI::Batch do
    it "can be instantiated with defaults" do
      instance = OpenAI::Batch.new
      instance.should be_a(OpenAI::Batch)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::Batch.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchObject do
    it "has enum values" do
      OpenAI::BatchObject.values.size.should be > 0
    end
  end

  describe OpenAI::BatchErrors do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchErrors.new
      instance.should be_a(OpenAI::BatchErrors)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchErrors.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchStatus do
    it "has enum values" do
      OpenAI::BatchStatus.values.size.should be > 0
    end
  end

  describe OpenAI::BatchUsage do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchUsage.new
      instance.should be_a(OpenAI::BatchUsage)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchUsage.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchUsageInputTokensDetails do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchUsageInputTokensDetails.new
      instance.should be_a(OpenAI::BatchUsageInputTokensDetails)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchUsageInputTokensDetails.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchUsageOutputTokensDetails do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchUsageOutputTokensDetails.new
      instance.should be_a(OpenAI::BatchUsageOutputTokensDetails)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchUsageOutputTokensDetails.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchRequestInput do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchRequestInput.new
      instance.should be_a(OpenAI::BatchRequestInput)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchRequestInput.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchRequestInputMethod do
    it "has enum values" do
      OpenAI::BatchRequestInputMethod.values.size.should be > 0
    end
  end

  describe OpenAI::BatchRequestOutput do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchRequestOutput.new
      instance.should be_a(OpenAI::BatchRequestOutput)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchRequestOutput.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
