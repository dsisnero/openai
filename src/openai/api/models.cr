# Models API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Models API ===

    # List models
    # Lists the currently available models, and provides basic information about each one such as the owner and availability.
    def list_models : ListModelsResponse
      path = "/models"
      response = request("GET", path)
      ListModelsResponse.from_json(response.body)
    end

    # Retrieve model
    # Retrieves a model instance, providing basic information about the model such as the owner and permissioning.
    def retrieve_model(model : String) : Model
      path = "/models/#{model}"
      response = request("GET", path)
      Model.from_json(response.body)
    end

    # Delete a fine-tuned model
    # Delete a fine-tuned model. You must have the Owner role in your organization to delete a model.
    def delete_model(model : String) : DeleteModelResponse
      path = "/models/#{model}"
      response = request("DELETE", path)
      DeleteModelResponse.from_json(response.body)
    end
  end
end
