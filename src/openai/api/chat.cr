# Chat API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Chat API ===

    # List Chat Completions
    # List stored Chat Completions. Only Chat Completions that have been stored
    # with the `store` parameter set to `true` will be returned.
    def list_chat_completions(model : String? = nil, metadata : Metadata? = nil, after : String? = nil, limit : Int64? = nil, order : String? = nil) : ChatCompletionList
      path = "/chat/completions"
      params = URI::Params.new
      params["model"] = model.to_s if model
      params["metadata"] = metadata.to_s if metadata
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      path = "/chat/completions?#{params}" unless params.empty?
      response = request("GET", path)
      ChatCompletionList.from_json(response.body)
    end

    # Create chat completion
    # **Starting a new project?** We recommend trying [Responses](https://platform.openai.com/docs/api-reference/responses)
    # to take advantage of the latest OpenAI platform features. Compare
    # [Chat Completions with Responses](https://platform.openai.com/docs/guides/responses-vs-chat-completions?api-mode=responses).
    #
    # ---
    #
    # Creates a model response for the given chat conversation. Learn more in the
    # [text generation](https://platform.openai.com/docs/guides/text-generation), [vision](https://platform.openai.com/docs/guides/vision),
    # and [audio](https://platform.openai.com/docs/guides/audio) guides.
    #
    # Parameter support can differ depending on the model used to generate the
    # response, particularly for newer reasoning models. Parameters that are only
    # supported for reasoning models are noted below. For the current state of
    # unsupported parameters in reasoning models,
    # [refer to the reasoning guide](https://platform.openai.com/docs/guides/reasoning).
    def create_chat_completion(request_body : CreateChatCompletionRequest) : CreateChatCompletionResponse
      path = "/chat/completions"
      response = request("POST", path, body: request_body.to_json)
      CreateChatCompletionResponse.from_json(response.body)
    end

    # Streaming version of create_chat_completion
    def create_chat_completion_stream(request_body : CreateChatCompletionRequest, &block : CreateChatCompletionStreamResponse ->)
      path = "/chat/completions"
      request_stream("POST", path, body: request_body.to_json) do |response|
        EventStream(CreateChatCompletionStreamResponse).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Get chat completion
    # Get a stored chat completion. Only Chat Completions that have been created
    # with the `store` parameter set to `true` will be returned.
    def get_chat_completion(completion_id : String) : CreateChatCompletionResponse
      path = "/chat/completions/#{completion_id}"
      response = request("GET", path)
      CreateChatCompletionResponse.from_json(response.body)
    end

    # Update chat completion
    # Modify a stored chat completion. Only Chat Completions that have been
    # created with the `store` parameter set to `true` can be modified. Currently,
    # the only supported modification is to update the `metadata` field.
    def update_chat_completion(completion_id : String, request_body : UpdateChatCompletionRequestBody) : CreateChatCompletionResponse
      path = "/chat/completions/#{completion_id}"
      response = request("POST", path, body: request_body.to_json)
      CreateChatCompletionResponse.from_json(response.body)
    end

    # Delete chat completion
    # Delete a stored chat completion. Only Chat Completions that have been
    # created with the `store` parameter set to `true` can be deleted.
    def delete_chat_completion(completion_id : String) : ChatCompletionDeleted
      path = "/chat/completions/#{completion_id}"
      response = request("DELETE", path)
      ChatCompletionDeleted.from_json(response.body)
    end

    # Get chat messages
    # Get the messages in a stored chat completion. Only Chat Completions that
    # have been created with the `store` parameter set to `true` will be
    # returned.
    def get_chat_completion_messages(completion_id : String, after : String? = nil, limit : Int64? = nil, order : String? = nil) : ChatCompletionMessageList
      path = "/chat/completions/#{completion_id}/messages"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      path = "/chat/completions/#{completion_id}/messages?#{params}" unless params.empty?
      response = request("GET", path)
      ChatCompletionMessageList.from_json(response.body)
    end

    # Cancel chat session
    # Cancel a ChatKit session
    def cancel_chat_session_method(session_id : String) : ChatSessionResource
      path = "/chatkit/sessions/#{session_id}/cancel"
      response = request("POST", path)
      ChatSessionResource.from_json(response.body)
    end

    # Create ChatKit session
    # Create a ChatKit session
    def create_chat_session_method(request_body : CreateChatSessionBody? = nil) : ChatSessionResource
      path = "/chatkit/sessions"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      ChatSessionResource.from_json(response.body)
    end

    # List ChatKit thread items
    def list_thread_items_method(thread_id : String, limit : Int64? = nil, order : OrderEnum? = nil, after : String? = nil, before : String? = nil) : ThreadItemListResource
      path = "/chatkit/threads/#{thread_id}/items"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/chatkit/threads/#{thread_id}/items?#{params}" unless params.empty?
      response = request("GET", path)
      ThreadItemListResource.from_json(response.body)
    end

    # Retrieve ChatKit thread
    # Retrieve a ChatKit thread
    def get_thread_method(thread_id : String) : ThreadResource
      path = "/chatkit/threads/#{thread_id}"
      response = request("GET", path)
      ThreadResource.from_json(response.body)
    end

    # Delete ChatKit thread
    # Delete a ChatKit thread
    def delete_thread_method(thread_id : String) : DeletedThreadResource
      path = "/chatkit/threads/#{thread_id}"
      response = request("DELETE", path)
      DeletedThreadResource.from_json(response.body)
    end

    # List ChatKit threads
    def list_threads_method(limit : Int64? = nil, order : OrderEnum? = nil, after : String? = nil, before : String? = nil, user : String? = nil) : ThreadListResource
      path = "/chatkit/threads"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      params["user"] = user.to_s if user
      path = "/chatkit/threads?#{params}" unless params.empty?
      response = request("GET", path)
      ThreadListResource.from_json(response.body)
    end
  end
end
