# OpenAI API Client
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "http/client"
require "json"
require "uri"

require "./error"
require "./multipart"
require "./streaming"
require "./types"
require "./api/assistants"
require "./api/audio"
require "./api/batch"
require "./api/chat"
require "./api/common"
require "./api/completions"
require "./api/embeddings"
require "./api/evals"
require "./api/files"
require "./api/fine_tuning"
require "./api/images"
require "./api/models"
require "./api/moderations"
require "./api/uploads"
require "./api/vector_stores"

module OpenAI
  class Client
    DEFAULT_BASE_URL = "https://api.openai.com/v1"
    DEFAULT_TIMEOUT  = 120.seconds

    property api_key : String
    property base_url : String
    property timeout : Time::Span
    property organization : String?

    def initialize(
      @api_key : String = ENV["OPENAI_API_KEY"]? || "",
      @base_url : String = DEFAULT_BASE_URL,
      @timeout : Time::Span = DEFAULT_TIMEOUT,
      @organization : String? = ENV["OPENAI_ORGANIZATION"]?,
    )
      raise ArgumentError.new("API key is required") if @api_key.empty?
    end

    protected def request(
      method : String,
      path : String,
      body : String? = nil,
      content_type : String = "application/json",
    ) : HTTP::Client::Response
      uri = URI.parse(base_url)
      client = HTTP::Client.new(uri)
      client.read_timeout = timeout
      client.connect_timeout = timeout

      headers = HTTP::Headers{
        "Authorization" => "Bearer #{api_key}",
        "Content-Type"  => content_type,
        "OpenAI-Beta"   => "assistants=v2",
      }
      if org = organization
        headers["OpenAI-Organization"] = org
      end

      # Combine base URL path with endpoint path
      base_path = uri.path.chomp("/")
      endpoint_path = path.starts_with?("/") ? path : "/#{path}"
      full_path = base_path + endpoint_path

      response = case method.upcase
                 when "GET"    then client.get(full_path, headers: headers)
                 when "POST"   then client.post(full_path, headers: headers, body: body)
                 when "PUT"    then client.put(full_path, headers: headers, body: body)
                 when "PATCH"  then client.patch(full_path, headers: headers, body: body)
                 when "DELETE" then client.delete(full_path, headers: headers)
                 else               raise ArgumentError.new("Unsupported HTTP method: #{method}")
                 end

      handle_response(response)
    ensure
      client.try(&.close)
    end

    protected def request_stream(
      method : String,
      path : String,
      body : String? = nil,
      content_type : String = "application/json",
      &block : HTTP::Client::Response ->
    )
      uri = URI.parse(base_url)
      client = HTTP::Client.new(uri)
      client.read_timeout = timeout
      client.connect_timeout = timeout

      headers = HTTP::Headers{
        "Authorization" => "Bearer #{api_key}",
        "Content-Type"  => content_type,
        "OpenAI-Beta"   => "assistants=v2",
      }
      if org = organization
        headers["OpenAI-Organization"] = org
      end

      # Combine base URL path with endpoint path
      base_path = uri.path.chomp("/")
      endpoint_path = path.starts_with?("/") ? path : "/#{path}"
      full_path = base_path + endpoint_path

      case method.upcase
      when "POST"
        client.post(full_path, headers: headers, body: body) do |response|
          if response.success?
            block.call(response)
          else
            handle_error_response(response)
          end
        end
      when "GET"
        client.get(full_path, headers: headers) do |response|
          if response.success?
            block.call(response)
          else
            handle_error_response(response)
          end
        end
      else
        raise ArgumentError.new("Streaming not supported for #{method}")
      end
    ensure
      client.try(&.close)
    end

    private def handle_error_response(response : HTTP::Client::Response)
      body = response.body_io?.try(&.gets_to_end) || ""
      case response.status_code
      when 400      then raise BadRequestError.new("Bad Request", body)
      when 401      then raise AuthenticationError.new("Authentication failed", body)
      when 403      then raise PermissionError.new("Permission denied", body)
      when 404      then raise NotFoundError.new("Resource not found", body)
      when 429      then raise RateLimitError.new("Rate limit exceeded", body)
      when 500..599 then raise ServerError.new("Server error", body)
      else               raise APIError.new("HTTP #{response.status_code}", body)
      end
    end

    private def handle_response(response : HTTP::Client::Response) : HTTP::Client::Response
      case response.status_code
      when 200, 201
        response
      when 400
        begin
          error = ErrorResponse.from_json(response.body)
          raise BadRequestError.new(error.error.message, response.body)
        rescue ex : JSON::ParseException
          raise BadRequestError.new("Bad request", response.body)
        end
      when 401
        raise AuthenticationError.new("Invalid API key", response.body)
      when 403
        raise PermissionError.new("Permission denied", response.body)
      when 404
        raise NotFoundError.new("Resource not found", response.body)
      when 429
        raise RateLimitError.new("Rate limit exceeded", response.body)
      when 500..599
        raise ServerError.new("Server error: #{response.status_code}", response.body)
      else
        raise APIError.new("Unexpected status: #{response.status_code}", response.body)
      end
    end
  end
end
