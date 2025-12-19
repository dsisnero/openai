# Audio Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI Audio Types" do
  describe OpenAI::AudioResponseFormat do
    it "has enum values" do
      OpenAI::AudioResponseFormat.values.size.should be > 0
    end
  end

  describe OpenAI::AudioTranscription do
    it "can be instantiated with defaults" do
      instance = OpenAI::AudioTranscription.new
      instance.should be_a(OpenAI::AudioTranscription)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::AudioTranscription.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::AudioTranscriptionModel do
    it "has enum values" do
      OpenAI::AudioTranscriptionModel.values.size.should be > 0
    end
  end

  describe OpenAI::CreateSpeechRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateSpeechRequest.new
      instance.should be_a(OpenAI::CreateSpeechRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateSpeechRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateSpeechRequestModel do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateSpeechRequestModelEnum2 do
    it "has enum values" do
      OpenAI::CreateSpeechRequestModelEnum2.values.size.should be > 0
    end
  end

  describe OpenAI::CreateSpeechRequestResponseFormat do
    it "has enum values" do
      OpenAI::CreateSpeechRequestResponseFormat.values.size.should be > 0
    end
  end

  describe OpenAI::CreateSpeechRequestStreamFormat do
    it "has enum values" do
      OpenAI::CreateSpeechRequestStreamFormat.values.size.should be > 0
    end
  end

  describe OpenAI::CreateSpeechResponseStreamEvent do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateTranscriptionRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateTranscriptionRequest.new
      instance.should be_a(OpenAI::CreateTranscriptionRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateTranscriptionRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end
end
