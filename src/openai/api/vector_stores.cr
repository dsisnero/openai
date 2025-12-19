# VectorStores API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === VectorStores API ===

    # List vector stores
    # Returns a list of vector stores.
    def list_vector_stores(limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil) : ListVectorStoresResponse
      path = "/vector_stores"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      path = "/vector_stores?#{params}" unless params.empty?
      response = request("GET", path)
      ListVectorStoresResponse.from_json(response.body)
    end

    # Create vector store
    # Create a vector store.
    def create_vector_store(request_body : CreateVectorStoreRequest) : VectorStoreObject
      path = "/vector_stores"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreObject.from_json(response.body)
    end

    # Retrieve vector store
    # Retrieves a vector store.
    def get_vector_store(vector_store_id : String) : VectorStoreObject
      path = "/vector_stores/#{vector_store_id}"
      response = request("GET", path)
      VectorStoreObject.from_json(response.body)
    end

    # Modify vector store
    # Modifies a vector store.
    def modify_vector_store(vector_store_id : String, request_body : UpdateVectorStoreRequest) : VectorStoreObject
      path = "/vector_stores/#{vector_store_id}"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreObject.from_json(response.body)
    end

    # Delete vector store
    # Delete a vector store.
    def delete_vector_store(vector_store_id : String) : DeleteVectorStoreResponse
      path = "/vector_stores/#{vector_store_id}"
      response = request("DELETE", path)
      DeleteVectorStoreResponse.from_json(response.body)
    end

    # Create vector store file batch
    # Create a vector store file batch.
    def create_vector_store_file_batch(vector_store_id : String, request_body : CreateVectorStoreFileBatchRequest) : VectorStoreFileBatchObject
      path = "/vector_stores/#{vector_store_id}/file_batches"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreFileBatchObject.from_json(response.body)
    end

    # Retrieve vector store file batch
    # Retrieves a vector store file batch.
    def get_vector_store_file_batch(vector_store_id : String, batch_id : String) : VectorStoreFileBatchObject
      path = "/vector_stores/#{vector_store_id}/file_batches/#{batch_id}"
      response = request("GET", path)
      VectorStoreFileBatchObject.from_json(response.body)
    end

    # Cancel vector store file batch
    # Cancel a vector store file batch. This attempts to cancel the processing of files in this batch as soon as possible.
    def cancel_vector_store_file_batch(vector_store_id : String, batch_id : String) : VectorStoreFileBatchObject
      path = "/vector_stores/#{vector_store_id}/file_batches/#{batch_id}/cancel"
      response = request("POST", path)
      VectorStoreFileBatchObject.from_json(response.body)
    end

    # List vector store files in a batch
    # Returns a list of vector store files in a batch.
    def list_files_in_vector_store_batch(vector_store_id : String, batch_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil, filter : String? = nil) : ListVectorStoreFilesResponse
      path = "/vector_stores/#{vector_store_id}/file_batches/#{batch_id}/files"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      params["filter"] = filter.to_s if filter
      path = "/vector_stores/#{vector_store_id}/file_batches/#{batch_id}/files?#{params}" unless params.empty?
      response = request("GET", path)
      ListVectorStoreFilesResponse.from_json(response.body)
    end

    # List vector store files
    # Returns a list of vector store files.
    def list_vector_store_files(vector_store_id : String, limit : Int64? = nil, order : String? = nil, after : String? = nil, before : String? = nil, filter : String? = nil) : ListVectorStoreFilesResponse
      path = "/vector_stores/#{vector_store_id}/files"
      params = URI::Params.new
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["after"] = after.to_s if after
      params["before"] = before.to_s if before
      params["filter"] = filter.to_s if filter
      path = "/vector_stores/#{vector_store_id}/files?#{params}" unless params.empty?
      response = request("GET", path)
      ListVectorStoreFilesResponse.from_json(response.body)
    end

    # Create vector store file
    # Create a vector store file by attaching a [File](https://platform.openai.com/docs/api-reference/files) to a [vector store](https://platform.openai.com/docs/api-reference/vector-stores/object).
    def create_vector_store_file(vector_store_id : String, request_body : CreateVectorStoreFileRequest) : VectorStoreFileObject
      path = "/vector_stores/#{vector_store_id}/files"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreFileObject.from_json(response.body)
    end

    # Retrieve vector store file
    # Retrieves a vector store file.
    def get_vector_store_file(vector_store_id : String, file_id : String) : VectorStoreFileObject
      path = "/vector_stores/#{vector_store_id}/files/#{file_id}"
      response = request("GET", path)
      VectorStoreFileObject.from_json(response.body)
    end

    # Update vector store file attributes
    # Update attributes on a vector store file.
    def update_vector_store_file_attributes(vector_store_id : String, file_id : String, request_body : UpdateVectorStoreFileAttributesRequest) : VectorStoreFileObject
      path = "/vector_stores/#{vector_store_id}/files/#{file_id}"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreFileObject.from_json(response.body)
    end

    # Delete vector store file
    # Delete a vector store file. This will remove the file from the vector store but the file itself will not be deleted. To delete the file, use the [delete file](https://platform.openai.com/docs/api-reference/files/delete) endpoint.
    def delete_vector_store_file(vector_store_id : String, file_id : String) : DeleteVectorStoreFileResponse
      path = "/vector_stores/#{vector_store_id}/files/#{file_id}"
      response = request("DELETE", path)
      DeleteVectorStoreFileResponse.from_json(response.body)
    end

    # Retrieve vector store file content
    # Retrieve the parsed contents of a vector store file.
    def retrieve_vector_store_file_content(vector_store_id : String, file_id : String) : VectorStoreFileContentResponse
      path = "/vector_stores/#{vector_store_id}/files/#{file_id}/content"
      response = request("GET", path)
      VectorStoreFileContentResponse.from_json(response.body)
    end

    # Search vector store
    # Search a vector store for relevant chunks based on a query and file attributes filter.
    def search_vector_store(vector_store_id : String, request_body : VectorStoreSearchRequest) : VectorStoreSearchResultsPage
      path = "/vector_stores/#{vector_store_id}/search"
      response = request("POST", path, body: request_body.to_json)
      VectorStoreSearchResultsPage.from_json(response.body)
    end
  end
end
