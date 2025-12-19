# DeepSeek Provider
#
# This provider adds compatibility for the DeepSeek API (https://api.deepseek.com).
#
# ## Differences from OpenAI API
#
# - `Model.created` field is not returned by DeepSeek's `/models` endpoint
# - DeepSeek uses model names like "deepseek-chat", "deepseek-coder"
#
# ## Usage
#
# ```
# require "openai"
# require "openai/providers/deepseek"
#
# client = OpenAI::Providers::DeepSeek::Client.new(
#   api_key: ENV["DEEPSEEK_API_KEY"]
# )
#
# # List models (works with DeepSeek's response format)
# models = client.list_models
# models.data.each { |m| puts m.id }
#
# # Chat completions work the same as OpenAI
# request = OpenAI::CreateChatCompletionRequest.new(model: "deepseek-chat")
#   .add_user_message("Hello!")
#
# response = client.create_chat_completion(request)
# puts response.choices.first.message.content
# ```

require "../client"
require "../types"

module OpenAI
  module Providers
    module DeepSeek
      BASE_URL = "https://api.deepseek.com"

      # DeepSeek's Model response doesn't include `created` timestamp
      class Model
        include JSON::Serializable

        # The model identifier
        property id : String

        # The Unix timestamp - optional for DeepSeek compatibility
        @[JSON::Field(emit_null: false)]
        property created : Int64?

        # The object type, which is always "model"
        property object : String

        # The organization that owns the model
        property owned_by : String

        def initialize(
          @id : String = "",
          @created : Int64? = nil,
          @object : String = "model",
          @owned_by : String = "",
        )
        end

        # Convert to standard OpenAI Model (for interoperability)
        def to_openai_model : OpenAI::Model
          OpenAI::Model.new(
            id: id,
            created: created || 0_i64,
            object: OpenAI::ModelObject::Model,
            owned_by: owned_by
          )
        end
      end

      # DeepSeek's list models response
      class ListModelsResponse
        include JSON::Serializable

        property object : String
        property data : Array(Model)

        def initialize(
          @object : String = "list",
          @data : Array(Model) = [] of Model,
        )
        end

        # Convert to standard OpenAI ListModelsResponse
        def to_openai_response : OpenAI::ListModelsResponse
          OpenAI::ListModelsResponse.new(
            object: OpenAI::ListModelsResponseObject::List,
            data: data.map(&.to_openai_model)
          )
        end
      end

      # DeepSeek API Client
      #
      # Extends the base OpenAI client with DeepSeek-specific overrides.
      class Client < OpenAI::Client
        def initialize(
          api_key : String = ENV["DEEPSEEK_API_KEY"]? || "",
          base_url : String = BASE_URL,
          timeout : Time::Span = OpenAI::Client::DEFAULT_TIMEOUT,
          organization : String? = nil,
        )
          super(
            api_key: api_key,
            base_url: base_url,
            timeout: timeout,
            organization: organization
          )
        end

        # Override list_models to use DeepSeek-compatible Model type
        def list_models : DeepSeek::ListModelsResponse
          path = "/models"
          response = request("GET", path)
          DeepSeek::ListModelsResponse.from_json(response.body)
        end

        # Override retrieve_model to use DeepSeek-compatible Model type
        def retrieve_model(model : String) : DeepSeek::Model
          path = "/models/#{model}"
          response = request("GET", path)
          DeepSeek::Model.from_json(response.body)
        end
      end
    end
  end
end
