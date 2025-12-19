# Multipart Form Data Encoding
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

require "random/secure"

module OpenAI
  module Multipart
    # Represents a file to be uploaded
    class FormFile
      property filename : String
      property content : IO | Bytes | String
      property content_type : String

      def initialize(@filename, @content, @content_type = "application/octet-stream")
      end
    end

    # Encode fields as multipart/form-data
    # Returns {body, content_type_header}
    def self.encode(fields : Hash(String, String | FormFile)) : {String, String}
      boundary = "----CrystalOpenAI9391e6551b2d9377b6c7485fb203abab"

      body = String.build do |io|
        fields.each do |name, value|
          io << "--" << boundary << "\r\n"
          case value
          when String
            io << "Content-Disposition: form-data; name=\"" << name << "\"\r\n\r\n"
            io << value
          when FormFile
            io << "Content-Disposition: form-data; name=\"" << name << "\"; filename=\"" << value.filename << "\"\r\n"
            io << "Content-Type: " << value.content_type << "\r\n\r\n"
            case content = value.content
            when IO
              IO.copy(content, io)
            when Bytes
              io.write(content)
            when String
              io << content
            end
          end
          io << "\r\n"
        end
        io << "--" << boundary << "--\r\n"
      end

      {body, "multipart/form-data; boundary=#{boundary}"}
    end
  end
end
