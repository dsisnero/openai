# Audio API Methods
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

module OpenAI
  class Client
    # === Audio API ===

    # Create speech
    # Generates audio from the input text.
    def create_speech(request_body : CreateSpeechRequest) : String
      path = "/audio/speech"
      response = request("POST", path, body: request_body.to_json)
      response.body
    end

    # Streaming version of create_speech
    def create_speech_stream(request_body : CreateSpeechRequest, &block : String ->)
      path = "/audio/speech"
      request_stream("POST", path, body: request_body.to_json) do |response|
        EventStream(String).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Create transcription
    # Transcribes audio into the input language.
    def create_transcription(request_body : CreateTranscriptionRequest) : CreateTranscriptionResponse
      path = "/audio/transcriptions"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      CreateTranscriptionResponse.from_json(response.body)
    end

    # Streaming version of create_transcription
    def create_transcription_stream(request_body : CreateTranscriptionRequest, &block : CreateTranscriptionResponse ->)
      path = "/audio/transcriptions"
      request_stream("POST", path) do |response|
        EventStream(CreateTranscriptionResponse).new(response.body_io).each do |event|
          block.call(event)
        end
      end
    end

    # Create translation
    # Translates audio into English.
    def create_translation(request_body : CreateTranslationRequest) : CreateTranslationResponse
      path = "/audio/translations"
      body, content_type = request_body.to_multipart
      response = request("POST", path, body: body, content_type: content_type)
      CreateTranslationResponse.from_json(response.body)
    end
  end
end
