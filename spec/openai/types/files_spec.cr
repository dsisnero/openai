# Files Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Files Types" do
  describe OpenAI::BatchFileExpirationAfter do
    it "can be instantiated with defaults" do
      instance = OpenAI::BatchFileExpirationAfter.new
      instance.should be_a(OpenAI::BatchFileExpirationAfter)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::BatchFileExpirationAfter.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::BatchFileExpirationAfterAnchor do
    it "has enum values" do
      OpenAI::BatchFileExpirationAfterAnchor.values.size.should be > 0
    end
  end

  describe OpenAI::CodeInterpreterFileOutput do
    it "can be instantiated with defaults" do
      instance = OpenAI::CodeInterpreterFileOutput.new
      instance.should be_a(OpenAI::CodeInterpreterFileOutput)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CodeInterpreterFileOutput.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CodeInterpreterFileOutputType do
    it "has enum values" do
      OpenAI::CodeInterpreterFileOutputType.values.size.should be > 0
    end
  end

  describe OpenAI::CodeInterpreterFileOutputFilesItem do
    it "can be instantiated with defaults" do
      instance = OpenAI::CodeInterpreterFileOutputFilesItem.new
      instance.should be_a(OpenAI::CodeInterpreterFileOutputFilesItem)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CodeInterpreterFileOutputFilesItem.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ContainerFileListResource do
    it "can be instantiated with defaults" do
      instance = OpenAI::ContainerFileListResource.new
      instance.should be_a(OpenAI::ContainerFileListResource)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ContainerFileListResource.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::ContainerFileResource do
    it "can be instantiated with defaults" do
      instance = OpenAI::ContainerFileResource.new
      instance.should be_a(OpenAI::ContainerFileResource)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::ContainerFileResource.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateContainerFileBody do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateContainerFileBody.new
      instance.should be_a(OpenAI::CreateContainerFileBody)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateContainerFileBody.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateFileRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateFileRequest.new
      instance.should be_a(OpenAI::CreateFileRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateFileRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateVectorStoreFileBatchRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateVectorStoreFileBatchRequest.new
      instance.should be_a(OpenAI::CreateVectorStoreFileBatchRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateVectorStoreFileBatchRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
