# Server-Sent Events (SSE) Streaming Support
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "http/client"
require "json"

module OpenAI
  # Represents a single SSE event
  class SSEEvent
    property event : String?
    property data : String
    property id : String?
    property retry_ms : Int32?

    def initialize(@data, @event = nil, @id = nil, @retry_ms = nil)
    end
  end

  # Iterator for SSE events from an HTTP response
  class SSEIterator
    include Iterator(SSEEvent)

    @io : IO
    @buffer : String
    @done : Bool

    def initialize(@io)
      @buffer = ""
      @done = false
    end

    def next : SSEEvent | Stop
      return stop if @done

      loop do
        # Try to parse an event from buffer
        if event = parse_event_from_buffer
          return event
        end

        # Read more data
        chunk = @io.gets
        if chunk.nil?
          @done = true
          return stop
        end

        @buffer += chunk + "\n"
      end
    end

    private def parse_event_from_buffer : SSEEvent?
      return unless @buffer.includes?("\n\n")

      parts = @buffer.split("\n\n", 2)
      event_str = parts[0]
      @buffer = parts[1]? || ""
      return if event_str.empty?

      event_type : String? = nil
      data_lines = [] of String
      id : String? = nil
      retry_val : Int32? = nil

      event_str.each_line do |line|
        case
        when line.starts_with?("data:")
          data_lines << line[5..].lstrip
        when line.starts_with?("event:")
          event_type = line[6..].lstrip
        when line.starts_with?("id:")
          id = line[3..].lstrip
        when line.starts_with?("retry:")
          retry_val = line[6..].lstrip.to_i?
        end
      end

      return if data_lines.empty?

      # Check for [DONE] marker
      data = data_lines.join("\n")
      if data == "[DONE]"
        @done = true
        return
      end

      SSEEvent.new(data: data, event: event_type, id: id, retry_ms: retry_val)
    end
  end

  # Stream wrapper that yields typed events
  class EventStream(T)
    include Enumerable(T)

    @iterator : SSEIterator

    def initialize(io : IO)
      @iterator = SSEIterator.new(io)
    end

    def each(&)
      @iterator.each do |sse_event|
        begin
          yield T.from_json(sse_event.data)
        rescue ex : JSON::ParseException
          # Skip malformed events
        end
      end
    end
  end
end
