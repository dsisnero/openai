# Assistants API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Assistants API ===

    # List assistants
    # Returns a list of assistants.
    def list_assistants(limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil) : ListAssistantsResponse
      path = "/assistants"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/assistants?#{params}" unless params.empty?
      response = request("GET", path)
      ListAssistantsResponse.from_json(response.body)
    end

    # Create assistant
    # Create an assistant with a model and instructions.
    def create_assistant(request_body : CreateAssistantRequest) : AssistantObject
      path = "/assistants"
      response = request("POST", path, body: request_body.to_json)
      AssistantObject.from_json(response.body)
    end

    # Retrieve assistant
    # Retrieves an assistant.
    def get_assistant(assistant_id : String) : AssistantObject
      path = "/assistants/#{assistant_id}"
      response = request("GET", path)
      AssistantObject.from_json(response.body)
    end

    # Modify assistant
    # Modifies an assistant.
    def modify_assistant(assistant_id : String, request_body : ModifyAssistantRequest) : AssistantObject
      path = "/assistants/#{assistant_id}"
      response = request("POST", path, body: request_body.to_json)
      AssistantObject.from_json(response.body)
    end

    # Delete assistant
    # Delete an assistant.
    def delete_assistant(assistant_id : String) : DeleteAssistantResponse
      path = "/assistants/#{assistant_id}"
      response = request("DELETE", path)
      DeleteAssistantResponse.from_json(response.body)
    end

    # Create thread
    # Create a thread.
    def create_thread(request_body : CreateThreadRequest? = nil) : ThreadObject
      path = "/threads"
      body = request_body.try(&.to_json)
      response = request("POST", path, body: body)
      ThreadObject.from_json(response.body)
    end

    # Create thread and run
    # Create a thread and run it in one request.
    def create_thread_and_run(request_body : CreateThreadAndRunRequest) : RunObject
      path = "/threads/runs"
      response = request("POST", path, body: request_body.to_json)
      RunObject.from_json(response.body)
    end

    # Retrieve thread
    # Retrieves a thread.
    def get_thread(thread_id : String) : ThreadObject
      path = "/threads/#{thread_id}"
      response = request("GET", path)
      ThreadObject.from_json(response.body)
    end

    # Modify thread
    # Modifies a thread.
    def modify_thread(thread_id : String, request_body : ModifyThreadRequest) : ThreadObject
      path = "/threads/#{thread_id}"
      response = request("POST", path, body: request_body.to_json)
      ThreadObject.from_json(response.body)
    end

    # Delete thread
    # Delete a thread.
    def delete_thread(thread_id : String) : DeleteThreadResponse
      path = "/threads/#{thread_id}"
      response = request("DELETE", path)
      DeleteThreadResponse.from_json(response.body)
    end

    # List messages
    # Returns a list of messages for a given thread.
    def list_messages(thread_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil, run_id : String? = nil) : ListMessagesResponse
      path = "/threads/#{thread_id}/messages"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      params["run_id"] = run_id.to_s if run_id
      path = "/threads/#{thread_id}/messages?#{params}" unless params.empty?
      response = request("GET", path)
      ListMessagesResponse.from_json(response.body)
    end

    # Create message
    # Create a message.
    def create_message(thread_id : String, request_body : CreateMessageRequest) : MessageObject
      path = "/threads/#{thread_id}/messages"
      response = request("POST", path, body: request_body.to_json)
      MessageObject.from_json(response.body)
    end

    # Retrieve message
    # Retrieve a message.
    def get_message(thread_id : String, message_id : String) : MessageObject
      path = "/threads/#{thread_id}/messages/#{message_id}"
      response = request("GET", path)
      MessageObject.from_json(response.body)
    end

    # Modify message
    # Modifies a message.
    def modify_message(thread_id : String, message_id : String, request_body : ModifyMessageRequest) : MessageObject
      path = "/threads/#{thread_id}/messages/#{message_id}"
      response = request("POST", path, body: request_body.to_json)
      MessageObject.from_json(response.body)
    end

    # Delete message
    # Deletes a message.
    def delete_message(thread_id : String, message_id : String) : DeleteMessageResponse
      path = "/threads/#{thread_id}/messages/#{message_id}"
      response = request("DELETE", path)
      DeleteMessageResponse.from_json(response.body)
    end

    # List runs
    # Returns a list of runs belonging to a thread.
    def list_runs(thread_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil) : ListRunsResponse
      path = "/threads/#{thread_id}/runs"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/threads/#{thread_id}/runs?#{params}" unless params.empty?
      response = request("GET", path)
      ListRunsResponse.from_json(response.body)
    end

    # Create run
    # Create a run.
    def create_run(thread_id : String, request_body : CreateRunRequest, include_value : Array(String)? = nil) : RunObject
      path = "/threads/#{thread_id}/runs"
      params = URI::Params.new
      params["include[]"] = include_value.to_s if include_value
      path = "/threads/#{thread_id}/runs?#{params}" unless params.empty?
      response = request("POST", path, body: request_body.to_json)
      RunObject.from_json(response.body)
    end

    # Retrieve run
    # Retrieves a run.
    def get_run(thread_id : String, run_id : String) : RunObject
      path = "/threads/#{thread_id}/runs/#{run_id}"
      response = request("GET", path)
      RunObject.from_json(response.body)
    end

    # Modify run
    # Modifies a run.
    def modify_run(thread_id : String, run_id : String, request_body : ModifyRunRequest) : RunObject
      path = "/threads/#{thread_id}/runs/#{run_id}"
      response = request("POST", path, body: request_body.to_json)
      RunObject.from_json(response.body)
    end

    # Cancel a run
    # Cancels a run that is `in_progress`.
    def cancel_run(thread_id : String, run_id : String) : RunObject
      path = "/threads/#{thread_id}/runs/#{run_id}/cancel"
      response = request("POST", path)
      RunObject.from_json(response.body)
    end

    # List run steps
    # Returns a list of run steps belonging to a run.
    def list_run_steps(thread_id : String, run_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil, include_value : Array(String)? = nil) : ListRunStepsResponse
      path = "/threads/#{thread_id}/runs/#{run_id}/steps"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      params["include[]"] = include_value.to_s if include_value
      path = "/threads/#{thread_id}/runs/#{run_id}/steps?#{params}" unless params.empty?
      response = request("GET", path)
      ListRunStepsResponse.from_json(response.body)
    end

    # Retrieve run step
    # Retrieves a run step.
    def get_run_step(thread_id : String, run_id : String, step_id : String, include_value : Array(String)? = nil) : RunStepObject
      path = "/threads/#{thread_id}/runs/#{run_id}/steps/#{step_id}"
      params = URI::Params.new
      params["include[]"] = include_value.to_s if include_value
      path = "/threads/#{thread_id}/runs/#{run_id}/steps/#{step_id}?#{params}" unless params.empty?
      response = request("GET", path)
      RunStepObject.from_json(response.body)
    end

    # Submit tool outputs to run
    # When a run has the `status: "requires_action"` and `required_action.type` is `submit_tool_outputs`, this endpoint can be used to submit the outputs from the tool calls once they're all completed. All outputs must be submitted in a single request.
    def submit_tool_ouputs_to_run(thread_id : String, run_id : String, request_body : SubmitToolOutputsRunRequest) : RunObject
      path = "/threads/#{thread_id}/runs/#{run_id}/submit_tool_outputs"
      response = request("POST", path, body: request_body.to_json)
      RunObject.from_json(response.body)
    end
  end
end
