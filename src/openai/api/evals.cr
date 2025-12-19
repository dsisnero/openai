# Evals API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Evals API ===

    # List evals
    # List evaluations for a project.
    def list_evals(after : String? = nil, limit : Int64? = nil, order : String? = nil, order_by : String? = nil) : EvalList
      path = "/evals"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["order_by"] = order_by.to_s if order_by
      path = "/evals?#{params}" unless params.empty?
      response = request("GET", path)
      EvalList.from_json(response.body)
    end

    # Create eval
    # Create the structure of an evaluation that can be used to test a model's performance.
    # An evaluation is a set of testing criteria and the config for a data source, which dictates the schema of the data used in the evaluation. After creating an evaluation, you can run it on different models and model parameters. We support several types of graders and datasources.
    # For more information, see the [Evals guide](https://platform.openai.com/docs/guides/evals).
    def create_eval(request_body : CreateEvalRequest) : Eval
      path = "/evals"
      response = request("POST", path, body: request_body.to_json)
      Eval.from_json(response.body)
    end

    # Get an eval
    # Get an evaluation by ID.
    def get_eval(eval_id : String) : Eval
      path = "/evals/#{eval_id}"
      response = request("GET", path)
      Eval.from_json(response.body)
    end

    # Update an eval
    # Update certain properties of an evaluation.
    def update_eval(eval_id : String, request_body : UpdateEvalRequestBody) : Eval
      path = "/evals/#{eval_id}"
      response = request("POST", path, body: request_body.to_json)
      Eval.from_json(response.body)
    end

    # Delete an eval
    # Delete an evaluation.
    def delete_eval(eval_id : String) : DeleteEvalResponse
      path = "/evals/#{eval_id}"
      response = request("DELETE", path)
      DeleteEvalResponse.from_json(response.body)
    end

    # Get eval runs
    # Get a list of runs for an evaluation.
    def get_eval_runs(eval_id : String, after : String? = nil, limit : Int64? = nil, order : String? = nil, status : String? = nil) : EvalRunList
      path = "/evals/#{eval_id}/runs"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["order"] = order.to_s if order
      params["status"] = status.to_s if status
      path = "/evals/#{eval_id}/runs?#{params}" unless params.empty?
      response = request("GET", path)
      EvalRunList.from_json(response.body)
    end

    # Create eval run
    # Kicks off a new run for a given evaluation, specifying the data source, and what model configuration to use to test. The datasource will be validated against the schema specified in the config of the evaluation.
    def create_eval_run(eval_id : String, request_body : CreateEvalRunRequest) : EvalRun
      path = "/evals/#{eval_id}/runs"
      response = request("POST", path, body: request_body.to_json)
      EvalRun.from_json(response.body)
    end

    # Get an eval run
    # Get an evaluation run by ID.
    def get_eval_run(eval_id : String, run_id : String) : EvalRun
      path = "/evals/#{eval_id}/runs/#{run_id}"
      response = request("GET", path)
      EvalRun.from_json(response.body)
    end

    # Cancel eval run
    # Cancel an ongoing evaluation run.
    def cancel_eval_run(eval_id : String, run_id : String) : EvalRun
      path = "/evals/#{eval_id}/runs/#{run_id}"
      response = request("POST", path)
      EvalRun.from_json(response.body)
    end

    # Delete eval run
    # Delete an eval run.
    def delete_eval_run(eval_id : String, run_id : String) : DeleteEvalRunResponse
      path = "/evals/#{eval_id}/runs/#{run_id}"
      response = request("DELETE", path)
      DeleteEvalRunResponse.from_json(response.body)
    end

    # Get eval run output items
    # Get a list of output items for an evaluation run.
    def get_eval_run_output_items(eval_id : String, run_id : String, after : String? = nil, limit : Int64? = nil, status : String? = nil, order : String? = nil) : EvalRunOutputItemList
      path = "/evals/#{eval_id}/runs/#{run_id}/output_items"
      params = URI::Params.new
      params["after"] = after.to_s if after
      params["limit"] = limit.to_s if limit
      params["status"] = status.to_s if status
      params["order"] = order.to_s if order
      path = "/evals/#{eval_id}/runs/#{run_id}/output_items?#{params}" unless params.empty?
      response = request("GET", path)
      EvalRunOutputItemList.from_json(response.body)
    end

    # Get an output item of an eval run
    # Get an evaluation run output item by ID.
    def get_eval_run_output_item(eval_id : String, run_id : String, output_item_id : String) : EvalRunOutputItem
      path = "/evals/#{eval_id}/runs/#{run_id}/output_items/#{output_item_id}"
      response = request("GET", path)
      EvalRunOutputItem.from_json(response.body)
    end
  end
end
