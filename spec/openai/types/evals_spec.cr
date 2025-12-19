# Evals Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Evals Types" do
  describe OpenAI::CreateEvalCustomDataSourceConfig do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEvalCustomDataSourceConfig.new
      instance.should be_a(OpenAI::CreateEvalCustomDataSourceConfig)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEvalCustomDataSourceConfig.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEvalCustomDataSourceConfigType do
    it "has enum values" do
      OpenAI::CreateEvalCustomDataSourceConfigType.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEvalItem do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateEvalItemSimpleInputMessage do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEvalItemSimpleInputMessage.new
      instance.should be_a(OpenAI::CreateEvalItemSimpleInputMessage)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEvalItemSimpleInputMessage.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEvalLabelModelGrader do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEvalLabelModelGrader.new
      instance.should be_a(OpenAI::CreateEvalLabelModelGrader)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEvalLabelModelGrader.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEvalLabelModelGraderType do
    it "has enum values" do
      OpenAI::CreateEvalLabelModelGraderType.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEvalLogsDataSourceConfig do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEvalLogsDataSourceConfig.new
      instance.should be_a(OpenAI::CreateEvalLogsDataSourceConfig)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEvalLogsDataSourceConfig.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEvalLogsDataSourceConfigType do
    it "has enum values" do
      OpenAI::CreateEvalLogsDataSourceConfigType.values.size.should be > 0
    end
  end

  describe OpenAI::CreateEvalRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateEvalRequest.new
      instance.should be_a(OpenAI::CreateEvalRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateEvalRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateEvalRequestDataSourceConfig do
    it "is defined" do
      true.should be_true
    end
  end
end
