# Uploads Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Uploads Types" do
  describe OpenAI::AddUploadPartRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::AddUploadPartRequest.new
      instance.should be_a(OpenAI::AddUploadPartRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AddUploadPartRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CompleteUploadRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CompleteUploadRequest.new
      instance.should be_a(OpenAI::CompleteUploadRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CompleteUploadRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateUploadRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateUploadRequest.new
      instance.should be_a(OpenAI::CreateUploadRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateUploadRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateUploadRequestPurpose do
    it "has enum values" do
      OpenAI::CreateUploadRequestPurpose.values.size.should be > 0
    end
  end

  describe OpenAI::Upload do
    it "can be instantiated with defaults" do
      instance = OpenAI::Upload.new
      instance.should be_a(OpenAI::Upload)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::Upload.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::UploadStatus do
    it "has enum values" do
      OpenAI::UploadStatus.values.size.should be > 0
    end
  end

  describe OpenAI::UploadObject do
    it "has enum values" do
      OpenAI::UploadObject.values.size.should be > 0
    end
  end

  describe OpenAI::UploadFile do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::UploadCertificateRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::UploadCertificateRequest.new
      instance.should be_a(OpenAI::UploadCertificateRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::UploadCertificateRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::UploadPart do
    it "can be instantiated with defaults" do
      instance = OpenAI::UploadPart.new
      instance.should be_a(OpenAI::UploadPart)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::UploadPart.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
