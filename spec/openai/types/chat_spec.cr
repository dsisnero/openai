# Chat Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Chat Types" do
  describe OpenAI::ChatCompletionAllowedTools do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionAllowedTools.new
      instance.should be_a(OpenAI::ChatCompletionAllowedTools)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionAllowedTools.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionAllowedToolsMode do
    it "has enum values" do
      OpenAI::ChatCompletionAllowedToolsMode.values.size.should be > 0
    end
  end

  describe OpenAI::ChatCompletionAllowedToolsChoice do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionAllowedToolsChoice.new
      instance.should be_a(OpenAI::ChatCompletionAllowedToolsChoice)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionAllowedToolsChoice.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionAllowedToolsChoiceType do
    it "has enum values" do
      OpenAI::ChatCompletionAllowedToolsChoiceType.values.size.should be > 0
    end
  end

  describe OpenAI::ChatCompletionDeleted do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionDeleted.new
      instance.should be_a(OpenAI::ChatCompletionDeleted)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionDeleted.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionDeletedObject do
    it "has enum values" do
      OpenAI::ChatCompletionDeletedObject.values.size.should be > 0
    end
  end

  describe OpenAI::ChatCompletionFunctionCallOption do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionFunctionCallOption.new
      instance.should be_a(OpenAI::ChatCompletionFunctionCallOption)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionFunctionCallOption.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionFunctions do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionFunctions.new
      instance.should be_a(OpenAI::ChatCompletionFunctions)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionFunctions.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionList do
    it "can be instantiated with defaults" do
      instance = OpenAI::ChatCompletionList.new
      instance.should be_a(OpenAI::ChatCompletionList)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ChatCompletionList.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ChatCompletionListObject do
    it "has enum values" do
      OpenAI::ChatCompletionListObject.values.size.should be > 0
    end
  end
end
