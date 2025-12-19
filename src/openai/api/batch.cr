# Batch API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Batch API ===

    # List batch
    # List your organization's batches.
    def list_batches(after : String? = nil, limit : Int64? = nil) : ListBatchesResponse
      path = "/batches"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      path = "/batches?#{params}" unless params.empty?
      response = request("GET", path)
      ListBatchesResponse.from_json(response.body)
    end

    # Create batch
    # Creates and executes a batch from an uploaded file of requests
    def create_batch(request_body : CreateBatchRequestBody) : Batch
      path = "/batches"
      response = request("POST", path, body: request_body.to_json)
      Batch.from_json(response.body)
    end

    # Retrieve batch
    # Retrieves a batch.
    def retrieve_batch(batch_id : String) : Batch
      path = "/batches/#{batch_id}"
      response = request("GET", path)
      Batch.from_json(response.body)
    end

    # Cancel batch
    # Cancels an in-progress batch. The batch will be in status `cancelling` for up to 10 minutes, before changing to `cancelled`, where it will have partial results (if any) available in the output file.
    def cancel_batch(batch_id : String) : Batch
      path = "/batches/#{batch_id}/cancel"
      response = request("POST", path)
      Batch.from_json(response.body)
    end
  end
end
