# OpenAI API Error Types
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "json"

module OpenAI
  # Base error class for all OpenAI API errors
  class APIError < Exception
    getter response_body : String?

    def initialize(message : String, @response_body : String? = nil)
      super(message)
    end
  end

  # 400 Bad Request errors
  class BadRequestError < APIError; end

  # 401 Authentication errors
  class AuthenticationError < APIError; end

  # 403 Permission denied errors
  class PermissionError < APIError; end

  # 404 Not found errors
  class NotFoundError < APIError; end

  # 429 Rate limit errors
  class RateLimitError < APIError; end

  # 5xx Server errors
  class ServerError < APIError; end

  # Request timeout errors
  class TimeoutError < APIError; end

  # Structured error response from OpenAI API
  class ErrorResponse
    include JSON::Serializable

    property error : ErrorDetail

    def initialize(@error : ErrorDetail = ErrorDetail.new)
    end
  end

  class ErrorDetail
    include JSON::Serializable

    property message : String

    @[JSON::Field(key: "type")]
    property error_type : String

    @[JSON::Field(emit_null: false)]
    property param : String?

    @[JSON::Field(emit_null: false)]
    property code : String?

    def initialize(
      @message : String = "",
      @error_type : String = "",
      @param : String? = nil,
      @code : String? = nil,
    )
    end
  end
end
