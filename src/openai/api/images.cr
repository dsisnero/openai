# Images API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Images API ===

    # Create image edit
    # Creates an edited or extended image given one or more source images and a prompt. This endpoint only supports `gpt-image-1` and `dall-e-2`.
    def create_image_edit(request_body : CreateImageEditRequest) : ImagesResponse
      path = "/images/edits"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      ImagesResponse.from_json(response.body)
    end

    # Streaming version of create_image_edit
    def create_image_edit_stream(request_body : CreateImageEditRequest, &block : ImagesResponse ->)
      path = "/images/edits"
      request_stream("POST", path) do |response|
        EventStream(ImagesResponse).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Create image
    # Creates an image given a prompt. [Learn more](https://platform.openai.com/docs/guides/images).
    def create_image(request_body : CreateImageRequest) : ImagesResponse
      path = "/images/generations"
      response = request("POST", path, body: request_body.to_json)
      ImagesResponse.from_json(response.body)
    end

    # Streaming version of create_image
    def create_image_stream(request_body : CreateImageRequest, &block : ImagesResponse ->)
      path = "/images/generations"
      request_stream("POST", path, body: request_body.to_json) do |response|
        EventStream(ImagesResponse).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Create image variation
    # Creates a variation of a given image. This endpoint only supports `dall-e-2`.
    def create_image_variation(request_body : CreateImageVariationRequest) : ImagesResponse
      path = "/images/variations"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      ImagesResponse.from_json(response.body)
    end
  end
end
