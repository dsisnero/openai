# Assistants Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Assistants Types" do
  describe OpenAI::AssistantObject do
    it "can be instantiated with defaults" do
      instance = OpenAI::AssistantObject.new
      instance.should be_a(OpenAI::AssistantObject)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AssistantObject.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssistantObjectObject do
    it "has enum values" do
      OpenAI::AssistantObjectObject.values.size.should be > 0
    end
  end

  describe OpenAI::AssistantObjectName do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssistantObjectDescription do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssistantObjectInstructions do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssistantObjectToolResources do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::AssistantObjectToolResourcesVariant1 do
    it "can be instantiated with defaults" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1.new
      instance.should be_a(OpenAI::AssistantObjectToolResourcesVariant1)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssistantObjectToolResourcesVariant1CodeInterpreter do
    it "can be instantiated with defaults" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1CodeInterpreter.new
      instance.should be_a(OpenAI::AssistantObjectToolResourcesVariant1CodeInterpreter)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1CodeInterpreter.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssistantObjectToolResourcesVariant1FileSearch do
    it "can be instantiated with defaults" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1FileSearch.new
      instance.should be_a(OpenAI::AssistantObjectToolResourcesVariant1FileSearch)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AssistantObjectToolResourcesVariant1FileSearch.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AssistantObjectTemperature do
    it "is defined" do
      true.should be_true
    end
  end
end
