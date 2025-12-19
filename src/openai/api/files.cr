# Files API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Files API ===

    # List files
    # Returns a list of files.
    def list_files(purpose : String? = nil, limit : Int64? = nil, order : String? = nil, after : String? = nil) : ListFilesResponse
      path = "/files"
      params = URI::Params.new
      params["purpose"] = purpose.to_s if purpose
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      path = "/files?#{params}" unless params.empty?
      response = request("GET", path)
      ListFilesResponse.from_json(response.body)
    end

    # Upload file
    # Upload a file that can be used across various endpoints. Individual files
    # can be up to 512 MB, and the size of all files uploaded by one organization
    # can be up to 1 TB.
    #
    # - The Assistants API supports files up to 2 million tokens and of specific
    #   file types. See the [Assistants Tools guide](https://platform.openai.com/docs/assistants/tools) for
    #   details.
    # - The Fine-tuning API only supports `.jsonl` files. The input also has
    #   certain required formats for fine-tuning
    #   [chat](https://platform.openai.com/docs/api-reference/fine-tuning/chat-input) or
    #   [completions](https://platform.openai.com/docs/api-reference/fine-tuning/completions-input) models.
    # - The Batch API only supports `.jsonl` files up to 200 MB in size. The input
    #   also has a specific required
    #   [format](https://platform.openai.com/docs/api-reference/batch/request-input).
    #
    # Please [contact us](https://help.openai.com/) if you need to increase these
    # storage limits.
    def create_file(request_body : CreateFileRequest) : OpenAIFile
      path = "/files"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      OpenAIFile.from_json(response.body)
    end

    # Retrieve file
    # Returns information about a specific file.
    def retrieve_file(file_id : String) : OpenAIFile
      path = "/files/#{file_id}"
      response = request("GET", path)
      OpenAIFile.from_json(response.body)
    end

    # Delete file
    # Delete a file and remove it from all vector stores.
    def delete_file(file_id : String) : DeleteFileResponse
      path = "/files/#{file_id}"
      response = request("DELETE", path)
      DeleteFileResponse.from_json(response.body)
    end

    # Retrieve file content
    # Returns the contents of the specified file.
    def download_file(file_id : String) : String
      path = "/files/#{file_id}/content"
      response = request("GET", path)
      response.body
    end
  end
end
