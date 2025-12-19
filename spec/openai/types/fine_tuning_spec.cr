# FineTuning Types Spec
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "../spec_helper"

describe "OpenAI FineTuning Types" do
  describe OpenAI::CreateFineTuningCheckpointPermissionRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateFineTuningCheckpointPermissionRequest.new
      instance.should be_a(OpenAI::CreateFineTuningCheckpointPermissionRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateFineTuningCheckpointPermissionRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateFineTuningJobRequest do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateFineTuningJobRequest.new
      instance.should be_a(OpenAI::CreateFineTuningJobRequest)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateFineTuningJobRequest.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateFineTuningJobRequestModel do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateFineTuningJobRequestModelEnum2 do
    it "has enum values" do
      OpenAI::CreateFineTuningJobRequestModelEnum2.values.size.should be > 0
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparameters do
    it "can be instantiated with defaults" do
      instance = OpenAI::CreateFineTuningJobRequestHyperparameters.new
      instance.should be_a(OpenAI::CreateFineTuningJobRequestHyperparameters)
    end

    it "can be serialized to JSON" do
      instance = OpenAI::CreateFineTuningJobRequestHyperparameters.new
      json = instance.to_json
      json.should be_a(String)
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparametersBatchSize do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparametersBatchSizeEnum1 do
    it "has enum values" do
      OpenAI::CreateFineTuningJobRequestHyperparametersBatchSizeEnum1.values.size.should be > 0
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparametersLearningRateMultiplier do
    it "is defined" do
      true.should be_true
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparametersLearningRateMultiplierEnum1 do
    it "has enum values" do
      OpenAI::CreateFineTuningJobRequestHyperparametersLearningRateMultiplierEnum1.values.size.should be > 0
    end
  end

  describe OpenAI::CreateFineTuningJobRequestHyperparametersNEpochs do
    it "is defined" do
      true.should be_true
    end
  end
end
