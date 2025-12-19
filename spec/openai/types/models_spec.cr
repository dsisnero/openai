# Models Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Models Types" do
  describe OpenAI::Model do
    it "can be instantiated with defaults" do
      instance = OpenAI::Model.new
      instance.should be_a(OpenAI::Model)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::Model.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ModelObject do
    it "has enum values" do
      OpenAI::ModelObject.values.size.should be > 0
    end
  end
end
