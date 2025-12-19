# FineTuning API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === FineTuning API ===

    # Run grader
    # Run a grader.
    def run_grader(request_body : RunGraderRequest) : RunGraderResponse
      path = "/fine_tuning/alpha/graders/run"
      response = request("POST", path, body: request_body.to_json)
      RunGraderResponse.from_json(response.body)
    end

    # Validate grader
    # Validate a grader.
    def validate_grader(request_body : ValidateGraderRequest) : ValidateGraderResponse
      path = "/fine_tuning/alpha/graders/validate"
      response = request("POST", path, body: request_body.to_json)
      ValidateGraderResponse.from_json(response.body)
    end

    # List checkpoint permissions
    # **NOTE:** This endpoint requires an [admin API key](../admin-api-keys).
    #
    # Organization owners can use this endpoint to view all permissions for a fine-tuned model checkpoint.
    def list_fine_tuning_checkpoint_permissions(fine_tuned_model_checkpoint : String, project_id : String? = nil, after : String? = nil, limit : Int64? = nil, order : String? = nil) : ListFineTuningCheckpointPermissionResponse
      path = "/fine_tuning/checkpoints/#{fine_tuned_model_checkpoint}/permissions"
      params = URI::Params.new
      params["project_id"] = project_id.to_s if project_id
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      path = "/fine_tuning/checkpoints/#{fine_tuned_model_checkpoint}/permissions?#{params}" unless params.empty?
      response = request("GET", path)
      ListFineTuningCheckpointPermissionResponse.from_json(response.body)
    end

    # Create checkpoint permissions
    # **NOTE:** Calling this endpoint requires an [admin API key](../admin-api-keys).
    #
    # This enables organization owners to share fine-tuned models with other projects in their organization.
    def create_fine_tuning_checkpoint_permission(fine_tuned_model_checkpoint : String, request_body : CreateFineTuningCheckpointPermissionRequest) : ListFineTuningCheckpointPermissionResponse
      path = "/fine_tuning/checkpoints/#{fine_tuned_model_checkpoint}/permissions"
      response = request("POST", path, body: request_body.to_json)
      ListFineTuningCheckpointPermissionResponse.from_json(response.body)
    end

    # Delete checkpoint permission
    # **NOTE:** This endpoint requires an [admin API key](../admin-api-keys).
    #
    # Organization owners can use this endpoint to delete a permission for a fine-tuned model checkpoint.
    def delete_fine_tuning_checkpoint_permission(fine_tuned_model_checkpoint : String, permission_id : String) : DeleteFineTuningCheckpointPermissionResponse
      path = "/fine_tuning/checkpoints/#{fine_tuned_model_checkpoint}/permissions/#{permission_id}"
      response = request("DELETE", path)
      DeleteFineTuningCheckpointPermissionResponse.from_json(response.body)
    end

    # List fine-tuning jobs
    # List your organization's fine-tuning jobs
    def list_paginated_fine_tuning_jobs(after : String? = nil, limit : Int64? = nil, metadata : Hash(String, String)? = nil) : ListPaginatedFineTuningJobsResponse
      path = "/fine_tuning/jobs"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["metadata"] = metadata.to_s if metadata
      path = "/fine_tuning/jobs?#{params}" unless params.empty?
      response = request("GET", path)
      ListPaginatedFineTuningJobsResponse.from_json(response.body)
    end

    # Create fine-tuning job
    # Creates a fine-tuning job which begins the process of creating a new model from a given dataset.
    #
    # Response includes details of the enqueued job including job status and the name of the fine-tuned models once complete.
    #
    # [Learn more about fine-tuning](https://platform.openai.com/docs/guides/model-optimization)
    def create_fine_tuning_job(request_body : CreateFineTuningJobRequest) : FineTuningJob
      path = "/fine_tuning/jobs"
      response = request("POST", path, body: request_body.to_json)
      FineTuningJob.from_json(response.body)
    end

    # Retrieve fine-tuning job
    # Get info about a fine-tuning job.
    #
    # [Learn more about fine-tuning](https://platform.openai.com/docs/guides/model-optimization)
    def retrieve_fine_tuning_job(fine_tuning_job_id : String) : FineTuningJob
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}"
      response = request("GET", path)
      FineTuningJob.from_json(response.body)
    end

    # Cancel fine-tuning
    # Immediately cancel a fine-tune job.
    def cancel_fine_tuning_job(fine_tuning_job_id : String) : FineTuningJob
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/cancel"
      response = request("POST", path)
      FineTuningJob.from_json(response.body)
    end

    # List fine-tuning checkpoints
    # List checkpoints for a fine-tuning job.
    def list_fine_tuning_job_checkpoints(fine_tuning_job_id : String, after : String? = nil, limit : Int64? = nil) : ListFineTuningJobCheckpointsResponse
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/checkpoints"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/checkpoints?#{params}" unless params.empty?
      response = request("GET", path)
      ListFineTuningJobCheckpointsResponse.from_json(response.body)
    end

    # List fine-tuning events
    # Get status updates for a fine-tuning job.
    def list_fine_tuning_events(fine_tuning_job_id : String, after : String? = nil, limit : Int64? = nil) : ListFineTuningJobEventsResponse
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/events"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/events?#{params}" unless params.empty?
      response = request("GET", path)
      ListFineTuningJobEventsResponse.from_json(response.body)
    end

    # Pause fine-tuning
    # Pause a fine-tune job.
    def pause_fine_tuning_job(fine_tuning_job_id : String) : FineTuningJob
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/pause"
      response = request("POST", path)
      FineTuningJob.from_json(response.body)
    end

    # Resume fine-tuning
    # Resume a fine-tune job.
    def resume_fine_tuning_job(fine_tuning_job_id : String) : FineTuningJob
      path = "/fine_tuning/jobs/#{fine_tuning_job_id}/resume"
      response = request("POST", path)
      FineTuningJob.from_json(response.body)
    end
  end
end
