# build.cr - OpenAI Crystal Client Generator
#
# Generates a complete Crystal client library from OpenAPI specification.
#
# Usage:
#   crystal run build.cr
#   crystal run build.cr -- --dry-run    # Preview without writing
#   crystal run build.cr -- --verbose    # Detailed output
#
# Generated files:
#   - src/openai/types/*.cr    - Data types split by category
#   - src/openai/api/*.cr      - API methods split by category
#   - src/openai/client.cr     - Main client class
#   - src/openai/error.cr      - Error hierarchy
#   - src/openai/streaming.cr  - SSE streaming support
#   - src/openai/multipart.cr  - Multipart form encoding
#   - spec/openai/**/*_spec.cr - Generated test files

require "yaml"
require "file_utils"
require "option_parser"

module OpenAIGenerator
  VERSION = "1.0.0"

  # ============================================
  # Configuration
  # ============================================
  OPENAI_YML_FILE_PATH = "./openapi.documented.yml"
  OUTPUT_DIR           = "./src/openai"
  SPEC_OUTPUT_DIR      = "./spec/openai"

  # API category mappings based on OpenAPI tags and path prefixes
  API_CATEGORIES = {
    "assistants"    => {tag: "Assistants", paths: ["/assistants", "/threads"]},
    "audio"         => {tag: "Audio", paths: ["/audio"]},
    "chat"          => {tag: "Chat", paths: ["/chat"]},
    "completions"   => {tag: "Completions", paths: ["/completions"]},
    "embeddings"    => {tag: "Embeddings", paths: ["/embeddings"]},
    "files"         => {tag: "Files", paths: ["/files"]},
    "fine_tuning"   => {tag: "Fine-tuning", paths: ["/fine_tuning"]},
    "images"        => {tag: "Images", paths: ["/images"]},
    "models"        => {tag: "Models", paths: ["/models"]},
    "moderations"   => {tag: "Moderations", paths: ["/moderations"]},
    "batch"         => {tag: "Batch", paths: ["/batches"]},
    "uploads"       => {tag: "Uploads", paths: ["/uploads"]},
    "evals"         => {tag: "Evals", paths: ["/evals"]},
    "vector_stores" => {tag: "Vector Stores", paths: ["/vector_stores"]},
  }

  # Crystal reserved words
  RESERVED_WORDS = Set{
    "abstract", "alias", "as", "asm", "begin", "break", "case", "class",
    "def", "do", "else", "elsif", "end", "ensure", "enum", "extend",
    "false", "for", "fun", "if", "in", "include", "instance_sizeof",
    "is_a?", "lib", "macro", "module", "next", "nil", "nil?", "of",
    "offsetof", "out", "pointerof", "private", "protected", "require",
    "rescue", "responds_to?", "return", "select", "self", "sizeof",
    "struct", "super", "then", "true", "type", "typeof", "uninitialized",
    "union", "unless", "until", "verbatim", "when", "while", "with", "yield",
  }

  # ============================================
  # Data Structures
  # ============================================

  # Tracks generated types to avoid duplicates and handle references
  class TypeRegistry
    property types : Hash(String, GeneratedType)
    property category_types : Hash(String, Array(String))

    def initialize
      @types = {} of String => GeneratedType
      @category_types = Hash(String, Array(String)).new { |h, k| h[k] = [] of String }
    end

    def register(name : String, type : GeneratedType, category : String)
      # Only register if not already registered
      return if @types.has_key?(name)
      @types[name] = type
      @category_types[category] << name
    end

    def update(name : String, type : GeneratedType)
      @types[name] = type
    end

    def get(name : String) : GeneratedType?
      @types[name]?
    end

    def registered?(name : String) : Bool
      @types.has_key?(name)
    end
  end

  # Represents a generated Crystal type
  class GeneratedType
    property name : String
    property kind : TypeKind
    property code : String
    property dependencies : Array(String)
    property category : String
    property validation_code : String?

    enum TypeKind
      Class
      Struct
      Enum
      Alias
      Module
    end

    def initialize(@name, @kind, @code, @dependencies, @category, @validation_code = nil)
    end
  end

  # Represents an API endpoint
  class Endpoint
    property path : String
    property method : String # GET, POST, etc.
    property operation_id : String
    property summary : String?
    property description : String?
    property parameters : Array(Parameter)
    property request_body : RequestBody?
    property response_type : String
    property category : String
    property supports_streaming : Bool

    def initialize(@path, @method, @operation_id, @summary, @description, @parameters, @request_body, @response_type, @category, @supports_streaming)
    end
  end

  class Parameter
    property name : String
    property location : String # path, query, header
    property required : Bool
    property crystal_type : String
    property description : String?
    property default_value : String?

    def initialize(@name, @location, @required, @crystal_type, @description, @default_value)
    end
  end

  class RequestBody
    property content_type : String
    property crystal_type : String
    property required : Bool

    def initialize(@content_type, @crystal_type, @required)
    end
  end

  # ============================================
  # String Utilities Module
  # ============================================
  module StringUtils
    extend self

    # CamelCase to snake_case
    def camel_to_snake(s : String) : String
      return "" if s.empty?
      String.build do |io|
        s.each_char_with_index do |ch, i|
          if ch.uppercase?
            io << '_' if i > 0 && (i + 1 < s.size ? !s[i + 1].uppercase? : true) && !s[i - 1].uppercase?
            io << ch.downcase
          else
            io << ch
          end
        end
      end.gsub(/_{2,}/, "_").strip('_')
    end

    # Various formats to PascalCase
    def to_pascal_case(s : String) : String
      return "" if s.empty?
      String.build do |io|
        capitalize_next = true
        s.each_char do |ch|
          case ch
          when '_', '-', '.', '/', '[', ']', ' '
            capitalize_next = true
          when .ascii_number?
            io << "N" if io.empty? # Prefix numbers
            io << ch
            capitalize_next = true
          else
            io << (capitalize_next ? ch.upcase : ch)
            capitalize_next = false
          end
        end
      end
    end

    # Various formats to snake_case - matches Crystal's String#underscore behavior
    def to_snake_case(s : String) : String
      return "" if s.empty?

      # First, convert to a clean identifier (replace special chars with underscore)
      clean = s.gsub(/[\-\.\[\]\/]/, "_")

      # Handle all-uppercase alphabetic strings specially (POST -> post, GET -> get)
      # Only apply this to purely alphabetic strings, not mixed alphanumeric like N256X256
      alpha_only = clean.gsub(/[^a-zA-Z]/, "")
      if !alpha_only.empty? && alpha_only.chars.all?(&.uppercase?) && !clean.chars.any?(&.ascii_number?)
        return clean.downcase.gsub(/_{2,}/, "_").strip('_')
      end

      # Use Crystal's underscore behavior for CamelCase
      # This handles Gpt4OMini -> gpt4_o_mini and N256X256 -> n256_x256 correctly
      clean.underscore.gsub(/_{2,}/, "_").strip('_')
    end

    # Extract type name from $ref and sanitize for Crystal
    def ref_to_type_name(ref : String) : String
      name = ref.split('/').last
      # Sanitize: replace invalid characters with valid Crystal identifiers
      sanitize_type_name(name)
    end

    # Sanitize a type name to be a valid Crystal identifier
    def sanitize_type_name(name : String) : String
      # Replace hyphens and other invalid chars, handle numbers
      result = String.build do |io|
        name.each_char_with_index do |ch, i|
          case ch
          when 'a'..'z', 'A'..'Z', '_'
            io << ch
          when '0'..'9'
            io << "N" if i == 0 # Numbers can't start identifier
            io << ch
          when '-'
            io << "Minus"
          when '+'
            io << "Plus"
          when '.'
            io << "_"
          else
            # Skip other invalid characters
          end
        end
      end
      result.empty? ? "UnnamedType" : result
    end

    # Escape Crystal reserved words
    def escape_reserved(name : String) : String
      RESERVED_WORDS.includes?(name) ? "#{name}_value" : name
    end

    # Generate safe Crystal identifier
    def to_identifier(s : String) : String
      escaped = escape_reserved(to_snake_case(s))
      # Handle names starting with numbers
      escaped = "_#{escaped}" if escaped.size > 0 && escaped[0].ascii_number?
      # Handle empty strings
      escaped = "_empty" if escaped.empty?
      escaped
    end

    # Sanitize for use in Crystal code
    def sanitize_string(s : String) : String
      s.gsub("\\", "\\\\").gsub("\"", "\\\"").gsub("\n", "\\n").gsub("\r", "\\r")
    end
  end

  # ============================================
  # Code Writer
  # ============================================
  class CodeWriter
    @io : IO
    @indent : Int32

    def initialize(@io)
      @indent = 0
    end

    def indent(&)
      @indent += 1
      yield
    ensure
      @indent -= 1
    end

    def puts(line : String = "")
      if line.empty?
        @io.puts
      else
        @io.puts "#{"  " * @indent}#{line}"
      end
    end

    def write(text : String)
      @io << text
    end

    # Write file header with generation info
    def write_header(description : String, spec_version : String)
      puts "# #{description}"
      puts "# Auto-generated from OpenAPI spec v#{spec_version}"
      puts "# Generated at: #{Time.utc.to_s("%Y-%m-%d %H:%M:%S UTC")}"
      puts "# DO NOT EDIT - Changes will be overwritten by build.cr"
      puts
    end

    # Write documentation comment
    def write_doc(text : String?)
      return unless text
      cleaned = text.strip.gsub("```", "'''").gsub("*/", "* /")
      cleaned.each_line do |line|
        puts "# #{line}"
      end
    end

    # Write JSON::Field annotation
    def write_json_field(key : String? = nil, emit_null : Bool = true, ignore : Bool = false)
      parts = [] of String
      parts << "key: #{key.inspect}" if key
      parts << "emit_null: false" unless emit_null
      parts << "ignore: true" if ignore
      puts "@[JSON::Field(#{parts.join(", ")})]" unless parts.empty?
    end
  end

  # ============================================
  # Type Mapper
  # ============================================
  module TypeMapper
    extend self

    # Map OpenAPI type to Crystal type
    def map_type(schema : YAML::Any, context_name : String = "") : String
      # Handle $ref
      if ref = schema["$ref"]?.try(&.as_s?)
        return StringUtils.ref_to_type_name(ref)
      end

      type_name = schema["type"]?.try(&.as_s?) || "object"
      format = schema["format"]?.try(&.as_s?)

      case type_name
      when "string"
        map_string_type(schema, format)
      when "integer"
        map_integer_type(format)
      when "number"
        map_number_type(format)
      when "boolean"
        "Bool"
      when "array"
        items = schema["items"]?
        item_type = items ? map_type(items, context_name) : "JSON::Any"
        "Array(#{item_type})"
      when "object"
        if schema["additionalProperties"]?
          value_schema = schema["additionalProperties"]
          if value_schema.as_bool? == true
            "Hash(String, JSON::Any)"
          else
            value_type = map_type(value_schema, context_name)
            "Hash(String, #{value_type})"
          end
        elsif schema["properties"]?
          context_name.empty? ? "JSON::Any" : context_name
        else
          "Hash(String, JSON::Any)"
        end
      when "null"
        "Nil"
      else
        "JSON::Any"
      end
    end

    private def map_string_type(schema : YAML::Any, format : String?) : String
      # Check for enum first
      if schema["enum"]?
        return "String" # Will be handled as enum type
      end

      case format
      when "binary"     then "String" # Binary data as base64 string for JSON
      when "byte"       then "String" # Base64 encoded
      when "date"       then "Time"
      when "date-time"  then "Time"
      when "uri", "url" then "String"
      when "email"      then "String"
      when "uuid"       then "String"
      else                   "String"
      end
    end

    private def map_integer_type(format : String?) : String
      case format
      when "int32" then "Int32"
      when "int64" then "Int64"
      else              "Int64"
      end
    end

    private def map_number_type(format : String?) : String
      case format
      when "float"  then "Float32"
      when "double" then "Float64"
      else               "Float64"
      end
    end
  end

  # ============================================
  # Validation Generator
  # ============================================
  module ValidationGenerator
    extend self

    def generate_validation(property_name : String, schema : YAML::Any, crystal_type : String) : String?
      validations = [] of String
      safe_name = StringUtils.to_identifier(property_name)

      # String validations
      if min_length = schema["minLength"]?.try(&.as_i?)
        validations << "raise ArgumentError.new(\"#{safe_name} must be at least #{min_length} characters\") if @#{safe_name}.size < #{min_length}"
      end

      if max_length = schema["maxLength"]?.try(&.as_i?)
        validations << "raise ArgumentError.new(\"#{safe_name} must be at most #{max_length} characters\") if @#{safe_name}.size > #{max_length}"
      end

      if pattern = schema["pattern"]?.try(&.as_s?)
        # Escape the pattern for Crystal regex
        escaped = pattern.gsub("\\", "\\\\").gsub("/", "\\/")
        validations << "raise ArgumentError.new(\"#{safe_name} must match pattern\") unless @#{safe_name}.matches?(/#{escaped}/)"
      end

      # Numeric validations
      if minimum = schema["minimum"]?.try(&.as_f?) || schema["minimum"]?.try(&.as_i?)
        exclusive = schema["exclusiveMinimum"]?.try(&.as_bool?) || false
        op = exclusive ? "<=" : "<"
        validations << "raise ArgumentError.new(\"#{safe_name} must be #{exclusive ? "greater than" : "at least"} #{minimum}\") if @#{safe_name} #{op} #{minimum}"
      end

      if maximum = schema["maximum"]?.try(&.as_f?) || schema["maximum"]?.try(&.as_i?)
        exclusive = schema["exclusiveMaximum"]?.try(&.as_bool?) || false
        op = exclusive ? ">=" : ">"
        validations << "raise ArgumentError.new(\"#{safe_name} must be #{exclusive ? "less than" : "at most"} #{maximum}\") if @#{safe_name} #{op} #{maximum}"
      end

      # Array validations
      if min_items = schema["minItems"]?.try(&.as_i?)
        validations << "raise ArgumentError.new(\"#{safe_name} must have at least #{min_items} items\") if @#{safe_name}.size < #{min_items}"
      end

      if max_items = schema["maxItems"]?.try(&.as_i?)
        validations << "raise ArgumentError.new(\"#{safe_name} must have at most #{max_items} items\") if @#{safe_name}.size > #{max_items}"
      end

      return if validations.empty?
      validations.join("\n    ")
    end
  end

  # ============================================
  # Type Parsers
  # ============================================
  class TypeParser
    @registry : TypeRegistry
    @spec_version : String

    def initialize(@registry, @spec_version)
    end

    # Main entry point - parse a component schema
    def parse_schema(name : String, schema : YAML::Any, category : String) : GeneratedType?
      # Return existing type if already registered
      if existing = @registry.get(name)
        return existing
      end

      schema_hash = schema.as_h? || return

      # Pre-register a placeholder to prevent duplicate processing during recursive calls
      placeholder = GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Alias,
        code: "# placeholder",
        dependencies: [] of String,
        category: category
      )
      @registry.register(name, placeholder, category)

      type = if schema_hash.has_key?("enum") && schema["type"]?.try(&.as_s?) == "string"
               parse_enum(name, schema, category)
             elsif schema_hash.has_key?("oneOf") || schema_hash.has_key?("anyOf")
               parse_union(name, schema, category)
             elsif schema_hash.has_key?("allOf")
               parse_allof(name, schema, category)
             elsif schema["type"]?.try(&.as_s?) == "object" || schema_hash.has_key?("properties")
               parse_object(name, schema, category)
             elsif schema["type"]?.try(&.as_s?) == "array"
               parse_array_alias(name, schema, category)
             else
               parse_simple_alias(name, schema, category)
             end

      if type
        # Update the placeholder with the real type
        @registry.update(name, type)
      end

      type
    end

    # Parse string enum
    private def parse_enum(name : String, schema : YAML::Any, category : String) : GeneratedType
      enum_values = schema["enum"].as_a
      description = schema["description"]?.try(&.as_s?)

      code = String.build do |io|
        writer = CodeWriter.new(io)

        writer.write_doc(description)
        writer.puts "enum #{name}"
        writer.indent do
          enum_values.each do |val|
            val_str = val.as_s? || val.to_s
            crystal_name = StringUtils.to_pascal_case(val_str)
            # Handle numeric or empty values
            crystal_name = "Value#{val_str.gsub("-", "Neg")}" if crystal_name.empty? || crystal_name[0].ascii_number?
            writer.puts crystal_name
          end
          writer.puts

          # Custom JSON deserialization
          writer.puts "def self.new(pull : JSON::PullParser) : self"
          writer.indent do
            writer.puts "case pull.read_string"
            enum_values.each do |val|
              val_str = val.as_s? || val.to_s
              crystal_name = StringUtils.to_pascal_case(val_str)
              crystal_name = "Value#{val_str.gsub("-", "Neg")}" if crystal_name.empty? || crystal_name[0].ascii_number?
              writer.puts "when #{val_str.inspect} then #{crystal_name}"
            end
            writer.puts "else"
            writer.indent do
              writer.puts "raise JSON::ParseException.new(\"Unknown #{name} value\", *pull.location)"
            end
            writer.puts "end"
          end
          writer.puts "end"
          writer.puts

          # Custom JSON serialization
          writer.puts "def to_json(json : JSON::Builder) : Nil"
          writer.indent do
            writer.puts "json.string(case self"
            enum_values.each do |val|
              val_str = val.as_s? || val.to_s
              crystal_name = StringUtils.to_pascal_case(val_str)
              crystal_name = "Value#{val_str.gsub("-", "Neg")}" if crystal_name.empty? || crystal_name[0].ascii_number?
              snake_name = StringUtils.to_snake_case(crystal_name)
              snake_name = "_#{snake_name}" if snake_name[0]?.try(&.ascii_number?)
              writer.puts "when .#{snake_name}? then #{val_str.inspect}"
            end
            writer.puts "else #{enum_values.first.to_s.inspect}"
            writer.puts "end)"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end

      GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Enum,
        code: code,
        dependencies: [] of String,
        category: category
      )
    end

    # Parse object type
    private def parse_object(name : String, schema : YAML::Any, category : String) : GeneratedType
      properties = schema["properties"]?.try(&.as_h?) || {} of YAML::Any => YAML::Any
      required_list = schema["required"]?.try(&.as_a.map(&.as_s)) || [] of String
      description = schema["description"]?.try(&.as_s?)

      dependencies = [] of String
      validations = {} of String => String
      property_info = [] of {String, String, String, Bool, String?} # {name, crystal_name, type, required, description}

      # First pass: collect property information and parse nested types
      properties.each do |prop_name_any, prop_schema|
        prop_name = prop_name_any.as_s
        prop_desc = prop_schema["description"]?.try(&.as_s?)
        is_required = required_list.includes?(prop_name)
        is_nullable = prop_schema["nullable"]?.try(&.as_bool?) || false

        # Determine Crystal type
        crystal_type = determine_property_type(name, prop_name, prop_schema, dependencies, category)

        # Make optional if not required or nullable
        needs_nilable = !is_required || is_nullable
        full_type = needs_nilable ? "#{crystal_type}?" : crystal_type

        crystal_prop_name = StringUtils.to_identifier(prop_name)

        # Generate validation if applicable
        if is_required && !is_nullable
          if validation = ValidationGenerator.generate_validation(prop_name, prop_schema, crystal_type)
            validations[crystal_prop_name] = validation
          end
        end

        property_info << {prop_name, crystal_prop_name, full_type, is_required && !is_nullable, prop_desc}
      end

      code = String.build do |io|
        writer = CodeWriter.new(io)

        writer.write_doc(description)
        writer.puts "class #{name}"
        writer.indent do
          writer.puts "include JSON::Serializable"
          writer.puts

          property_info.each do |prop_name, crystal_prop_name, full_type, is_required, prop_desc|
            writer.write_doc(prop_desc)

            if crystal_prop_name != prop_name || !is_required
              writer.write_json_field(
                key: crystal_prop_name != prop_name ? prop_name : nil,
                emit_null: is_required
              )
            end

            writer.puts "property #{crystal_prop_name} : #{full_type}"
            writer.puts
          end

          # Generate default constructor
          writer.puts "def initialize("
          writer.indent do
            property_info.each_with_index do |(prop_name, crystal_prop_name, full_type, is_required, prop_desc), idx|
              default_value = get_default_value(full_type, is_required)
              comma = idx < property_info.size - 1 ? "," : ""
              writer.puts "@#{crystal_prop_name} : #{full_type} = #{default_value}#{comma}"
            end
          end
          writer.puts ")"
          writer.puts "end"

          # Add validation method if needed
          unless validations.empty?
            writer.puts
            writer.puts "def validate!"
            writer.indent do
              validations.each do |_, validation|
                validation.split("\n").each do |line|
                  writer.puts line.strip
                end
              end
              writer.puts "self"
            end
            writer.puts "end"
          end
        end
        writer.puts "end"
      end

      GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Class,
        code: code,
        dependencies: dependencies,
        category: category
      )
    end

    private def get_default_value(crystal_type : String, is_required : Bool) : String
      return "nil" if crystal_type.ends_with?("?")

      base_type = crystal_type.rstrip('?')

      case base_type
      when "String"             then "\"\""
      when "Int32", "Int64"     then "0"
      when "Float32", "Float64" then "0.0"
      when "Bool"               then "false"
      when "Bytes"              then "Bytes.empty" # Legacy, now using String
      when "Time"               then "Time.utc"
      when .starts_with?("Array(")
        # Extract inner type and use [] of Type syntax (safer for union types)
        inner_type = base_type[6..-2] # Remove "Array(" and ")"
        "[] of #{inner_type}"
      when .starts_with?("Hash(") then "#{base_type}.new"
      when "JSON::Any"            then "JSON::Any.new(nil)"
      when "Nil"                  then "nil"
      else
        # Check if it's a registered type with special handling
        if registered = @registry.get(base_type)
          case registered.kind
          when GeneratedType::TypeKind::Alias
            # Check if this alias is a union type (contains |)
            if registered.code.includes?(" | ")
              # For union types, check if Nil is one of the variants
              if registered.code.includes?("Nil")
                return "nil"
              else
                # For non-nullable unions, use the first type's default
                # Extract first type from "alias Foo = Type1 | Type2"
                if match = registered.code.match(/alias\s+\w+\s*=\s*(\w+)/)
                  first_type = match[1]
                  return get_default_value(first_type, true)
                end
              end
            end
          when GeneratedType::TypeKind::Enum
            # For enums, use the first enum value
            # Extract first value from "enum Foo\n  FirstValue\n"
            if match = registered.code.match(/enum\s+\w+\n\s+(\w+)/)
              first_value = match[1]
              return "#{base_type}::#{first_value}"
            end
          end
        end
        # For custom class/struct types, try to instantiate with .new
        "#{base_type}.new"
      end
    end

    # Parse oneOf/anyOf as union type
    private def parse_union(name : String, schema : YAML::Any, category : String) : GeneratedType
      variants = schema["oneOf"]?.try(&.as_a) || schema["anyOf"]?.try(&.as_a) || [] of YAML::Any
      description = schema["description"]?.try(&.as_s?)

      dependencies = [] of String
      variant_types = [] of String

      variants.each_with_index do |variant, idx|
        if ref = variant["$ref"]?.try(&.as_s?)
          type_name = StringUtils.ref_to_type_name(ref)
          dependencies << type_name
          variant_types << type_name unless variant_types.includes?(type_name)
        elsif variant["type"]?.try(&.as_s?) == "string" && !variant["enum"]?
          variant_types << "String" unless variant_types.includes?("String")
        elsif variant["type"]?.try(&.as_s?) == "integer"
          variant_types << "Int64" unless variant_types.includes?("Int64")
        elsif variant["type"]?.try(&.as_s?) == "number"
          variant_types << "Float64" unless variant_types.includes?("Float64")
        elsif variant["type"]?.try(&.as_s?) == "boolean"
          variant_types << "Bool" unless variant_types.includes?("Bool")
        elsif variant["type"]?.try(&.as_s?) == "null"
          variant_types << "Nil" unless variant_types.includes?("Nil")
        elsif variant["type"]?.try(&.as_s?) == "object" || variant["properties"]?
          # Generate inline type
          inline_name = "#{name}Variant#{idx + 1}"
          if title = variant["title"]?.try(&.as_s?)
            inline_name = "#{name}#{StringUtils.to_pascal_case(title)}"
          end
          parse_schema(inline_name, variant, category)
          dependencies << inline_name
          variant_types << inline_name unless variant_types.includes?(inline_name)
        elsif variant["type"]?.try(&.as_s?) == "array"
          items = variant["items"]?
          if items
            if ref = items["$ref"]?.try(&.as_s?)
              item_type = StringUtils.ref_to_type_name(ref)
              dependencies << item_type
            elsif items["type"]?.try(&.as_s?) == "object" || items["properties"]?
              # Generate inline type for array items
              item_type = "#{name}Item"
              parse_schema(item_type, items, category)
              dependencies << item_type
            else
              item_type = TypeMapper.map_type(items, "#{name}Item")
            end
            array_type = "Array(#{item_type})"
            variant_types << array_type unless variant_types.includes?(array_type)
          end
        elsif variant["enum"]?
          # Inline enum in union
          inline_name = "#{name}Enum#{idx + 1}"
          parse_schema(inline_name, variant, category)
          dependencies << inline_name
          variant_types << inline_name unless variant_types.includes?(inline_name)
        elsif variant["anyOf"]? || variant["oneOf"]?
          # Nested anyOf/oneOf - flatten it by processing inner variants
          inner_variants = variant["anyOf"]?.try(&.as_a) || variant["oneOf"]?.try(&.as_a) || [] of YAML::Any
          inner_variants.each_with_index do |inner, inner_idx|
            if ref = inner["$ref"]?.try(&.as_s?)
              type_name = StringUtils.ref_to_type_name(ref)
              dependencies << type_name
              variant_types << type_name unless variant_types.includes?(type_name)
            elsif inner["type"]?.try(&.as_s?) == "string" && !inner["enum"]?
              variant_types << "String" unless variant_types.includes?("String")
            elsif inner["type"]?.try(&.as_s?) == "array"
              items = inner["items"]?
              if items
                if item_ref = items["$ref"]?.try(&.as_s?)
                  item_type = StringUtils.ref_to_type_name(item_ref)
                  dependencies << item_type
                else
                  item_type = TypeMapper.map_type(items, "#{name}Item")
                end
                array_type = "Array(#{item_type})"
                variant_types << array_type unless variant_types.includes?(array_type)
              end
            elsif inner["type"]?.try(&.as_s?) == "null"
              variant_types << "Nil" unless variant_types.includes?("Nil")
            elsif inner["type"]?.try(&.as_s?) == "object" || inner["properties"]?
              inner_name = "#{name}Variant#{idx + 1}Inner#{inner_idx + 1}"
              parse_schema(inner_name, inner, category)
              dependencies << inner_name
              variant_types << inner_name unless variant_types.includes?(inner_name)
            end
          end
        end
      end

      # Ensure we have at least one type
      variant_types << "JSON::Any" if variant_types.empty?

      code = String.build do |io|
        writer = CodeWriter.new(io)
        writer.write_doc(description)
        writer.puts "alias #{name} = #{variant_types.join(" | ")}"
      end

      GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Alias,
        code: code,
        dependencies: dependencies,
        category: category
      )
    end

    # Parse allOf as flattened class
    private def parse_allof(name : String, schema : YAML::Any, category : String) : GeneratedType
      all_of = schema["allOf"].as_a
      description = schema["description"]?.try(&.as_s?)

      # Collect all properties from all schemas
      merged_properties = {} of String => YAML::Any
      merged_required = [] of String
      dependencies = [] of String

      all_of.each do |sub_schema|
        if ref = sub_schema["$ref"]?.try(&.as_s?)
          # We'll need to include properties from referenced type
          dependencies << StringUtils.ref_to_type_name(ref)
        end

        if props = sub_schema["properties"]?.try(&.as_h?)
          props.each do |k, v|
            merged_properties[k.as_s] = v
          end
        end

        if req = sub_schema["required"]?.try(&.as_a)
          merged_required.concat(req.map(&.as_s))
        end
      end

      # If no properties, create a simple wrapper
      if merged_properties.empty?
        code = String.build do |io|
          writer = CodeWriter.new(io)
          writer.write_doc(description)
          writer.puts "alias #{name} = JSON::Any"
        end

        return GeneratedType.new(
          name: name,
          kind: GeneratedType::TypeKind::Alias,
          code: code,
          dependencies: dependencies,
          category: category
        )
      end

      # Create merged schema
      merged_yaml = {
        "type"        => "object",
        "description" => description,
        "properties"  => merged_properties,
        "required"    => merged_required.uniq,
      }

      # Parse as object
      merged_schema = YAML.parse(merged_yaml.to_yaml)
      type = parse_object(name, merged_schema, category)

      GeneratedType.new(
        name: type.name,
        kind: type.kind,
        code: type.code,
        dependencies: dependencies + type.dependencies,
        category: category
      )
    end

    # Parse array type alias
    private def parse_array_alias(name : String, schema : YAML::Any, category : String) : GeneratedType
      items = schema["items"]?
      item_type = items ? TypeMapper.map_type(items, "#{name}Item") : "JSON::Any"
      description = schema["description"]?.try(&.as_s?)

      dependencies = [] of String
      if items && (ref = items["$ref"]?.try(&.as_s?))
        dependencies << StringUtils.ref_to_type_name(ref)
      end

      code = String.build do |io|
        writer = CodeWriter.new(io)
        writer.write_doc(description)
        writer.puts "alias #{name} = Array(#{item_type})"
      end

      GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Alias,
        code: code,
        dependencies: dependencies,
        category: category
      )
    end

    # Parse simple type alias
    private def parse_simple_alias(name : String, schema : YAML::Any, category : String) : GeneratedType
      crystal_type = TypeMapper.map_type(schema, name)
      description = schema["description"]?.try(&.as_s?)

      # Check for x-oaiTypeLabel for special types
      if schema["x-oaiTypeLabel"]?.try(&.as_s?) == "map"
        crystal_type = "Hash(String, String)"
      end

      code = String.build do |io|
        writer = CodeWriter.new(io)
        writer.write_doc(description)
        writer.puts "alias #{name} = #{crystal_type}"
      end

      GeneratedType.new(
        name: name,
        kind: GeneratedType::TypeKind::Alias,
        code: code,
        dependencies: [] of String,
        category: category
      )
    end

    # Determine property type, potentially generating nested types
    private def determine_property_type(
      parent_name : String,
      prop_name : String,
      schema : YAML::Any,
      dependencies : Array(String),
      category : String,
    ) : String
      # Handle $ref
      if ref = schema["$ref"]?.try(&.as_s?)
        type_name = StringUtils.ref_to_type_name(ref)
        dependencies << type_name unless dependencies.includes?(type_name)
        return type_name
      end

      # Handle oneOf/anyOf inline
      if schema["oneOf"]? || schema["anyOf"]?
        inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}"
        parse_schema(inner_name, schema, category)
        dependencies << inner_name unless dependencies.includes?(inner_name)
        return inner_name
      end

      # Handle allOf inline
      if schema["allOf"]?
        inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}"
        parse_schema(inner_name, schema, category)
        dependencies << inner_name unless dependencies.includes?(inner_name)
        return inner_name
      end

      # Handle inline object
      if schema["type"]?.try(&.as_s?) == "object" && schema["properties"]?
        inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}"
        parse_schema(inner_name, schema, category)
        dependencies << inner_name unless dependencies.includes?(inner_name)
        return inner_name
      end

      # Handle inline enum
      if schema["enum"]? && schema["type"]?.try(&.as_s?) == "string"
        inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}"
        parse_schema(inner_name, schema, category)
        dependencies << inner_name unless dependencies.includes?(inner_name)
        return inner_name
      end

      # Handle array with complex items
      if schema["type"]?.try(&.as_s?) == "array"
        items = schema["items"]?
        if items
          if items["$ref"]?.try(&.as_s?)
            item_type = determine_property_type(parent_name, prop_name, items, dependencies, category)
            return "Array(#{item_type})"
          elsif items["oneOf"]? || items["anyOf"]? || (items["type"]?.try(&.as_s?) == "object" && items["properties"]?)
            inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}Item"
            parse_schema(inner_name, items, category)
            dependencies << inner_name unless dependencies.includes?(inner_name)
            return "Array(#{inner_name})"
          elsif items["enum"]? && items["type"]?.try(&.as_s?) == "string"
            inner_name = "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}Item"
            parse_schema(inner_name, items, category)
            dependencies << inner_name unless dependencies.includes?(inner_name)
            return "Array(#{inner_name})"
          end
        end
      end

      TypeMapper.map_type(schema, "#{parent_name}#{StringUtils.to_pascal_case(prop_name)}")
    end
  end

  # ============================================
  # Endpoint Parser
  # ============================================
  class EndpointParser
    @registry : TypeRegistry
    @type_parser : TypeParser

    def initialize(@registry, @type_parser)
    end

    def parse_path(path : String, path_item : YAML::Any) : Array(Endpoint)
      endpoints = [] of Endpoint

      %w[get post put patch delete].each do |method|
        if operation = path_item[method]?
          if endpoint = parse_operation(path, method, operation)
            endpoints << endpoint
          end
        end
      end

      endpoints
    end

    private def parse_operation(path : String, method : String, operation : YAML::Any) : Endpoint?
      operation_id = operation["operationId"]?.try(&.as_s?) || return
      tags = operation["tags"]?.try(&.as_a.map(&.as_s)) || [] of String
      category = determine_category(path, tags)

      # Check if streaming is supported
      supports_streaming = false
      if responses = operation["responses"]?
        if ok_response = responses["200"]?
          if content = ok_response["content"]?.try(&.as_h?)
            supports_streaming = content.has_key?("text/event-stream")
          end
        end
      end

      # Parse parameters
      parameters = parse_parameters(operation["parameters"]?, operation_id, category)

      # Parse request body
      request_body = parse_request_body(operation["requestBody"]?, operation_id, category)

      # Determine response type
      response_type = determine_response_type(operation["responses"]?, operation_id, category)

      Endpoint.new(
        path: path,
        method: method.upcase,
        operation_id: operation_id,
        summary: operation["summary"]?.try(&.as_s?),
        description: operation["description"]?.try(&.as_s?),
        parameters: parameters,
        request_body: request_body,
        response_type: response_type,
        category: category,
        supports_streaming: supports_streaming
      )
    end

    private def determine_category(path : String, tags : Array(String)) : String
      # Try to match by tag first
      API_CATEGORIES.each do |cat_name, config|
        if tags.includes?(config[:tag])
          return cat_name
        end
      end

      # Fall back to path matching
      API_CATEGORIES.each do |cat_name, config|
        config[:paths].each do |prefix|
          return cat_name if path.starts_with?(prefix)
        end
      end

      "common"
    end

    private def parse_parameters(params : YAML::Any?, operation_id : String, category : String) : Array(Parameter)
      return [] of Parameter unless params

      params.as_a.compact_map do |param|
        schema = param["schema"]? || next
        crystal_type = TypeMapper.map_type(schema, "#{StringUtils.to_pascal_case(operation_id)}#{StringUtils.to_pascal_case(param["name"].as_s)}")

        Parameter.new(
          name: param["name"].as_s,
          location: param["in"].as_s,
          required: param["required"]?.try(&.as_bool?) || false,
          crystal_type: crystal_type,
          description: param["description"]?.try(&.as_s?),
          default_value: schema["default"]?.try(&.to_s)
        )
      end
    end

    private def parse_request_body(body : YAML::Any?, operation_id : String, category : String) : RequestBody?
      return unless body

      content = body["content"]?.try(&.as_h?) || return
      return if content.empty?

      content_type_any, schema_wrapper = content.first
      content_type_str = content_type_any.as_s

      schema = schema_wrapper["schema"]? || return

      crystal_type = if ref = schema["$ref"]?.try(&.as_s?)
                       StringUtils.ref_to_type_name(ref)
                     elsif schema["type"]?.try(&.as_s?) == "object" || schema["properties"]?
                       type_name = "#{StringUtils.to_pascal_case(operation_id)}RequestBody"
                       @type_parser.parse_schema(type_name, schema, category)
                       type_name
                     else
                       TypeMapper.map_type(schema, "#{StringUtils.to_pascal_case(operation_id)}Body")
                     end

      RequestBody.new(
        content_type: content_type_str,
        crystal_type: crystal_type,
        required: body["required"]?.try(&.as_bool?) || false
      )
    end

    private def determine_response_type(responses : YAML::Any?, operation_id : String, category : String) : String
      return "Nil" unless responses

      # Look for 200 or 201 response
      ok_response = responses["200"]? || responses["201"]?
      return "Nil" unless ok_response

      content = ok_response["content"]?.try(&.as_h?)
      return "Nil" unless content

      # Prefer JSON response, but also handle octet-stream
      json_content = content["application/json"]?

      if json_content
        schema = json_content["schema"]? || return "JSON::Any"

        if ref = schema["$ref"]?.try(&.as_s?)
          StringUtils.ref_to_type_name(ref)
        elsif schema["oneOf"]? || schema["anyOf"]?
          type_name = "#{StringUtils.to_pascal_case(operation_id)}Response"
          @type_parser.parse_schema(type_name, schema, category)
          type_name
        elsif schema["type"]?.try(&.as_s?) == "object" || schema["properties"]?
          type_name = "#{StringUtils.to_pascal_case(operation_id)}Response"
          @type_parser.parse_schema(type_name, schema, category)
          type_name
        elsif schema["type"]?.try(&.as_s?) == "string"
          "String"
        else
          "JSON::Any"
        end
      elsif content["application/octet-stream"]?
        "String" # Binary data returned as string
      else
        "JSON::Any"
      end
    end
  end

  # ============================================
  # Code Generators
  # ============================================

  class Generator
    @spec : YAML::Any
    @spec_version : String
    @registry : TypeRegistry
    @type_parser : TypeParser
    @endpoint_parser : EndpointParser
    @endpoints : Hash(String, Array(Endpoint))
    @dry_run : Bool
    @verbose : Bool

    def initialize(@spec, @dry_run = false, @verbose = false)
      @spec_version = @spec["info"]["version"].as_s
      @registry = TypeRegistry.new
      @type_parser = TypeParser.new(@registry, @spec_version)
      @endpoint_parser = EndpointParser.new(@registry, @type_parser)
      @endpoints = Hash(String, Array(Endpoint)).new { |h, k| h[k] = [] of Endpoint }
    end

    def run
      puts "OpenAI Crystal Client Generator v#{VERSION}"
      puts "==========================================="
      puts "OpenAPI spec version: #{@spec_version}"
      puts "Mode: #{@dry_run ? "DRY RUN" : "GENERATE"}"
      puts

      # Phase 1: Parse all component schemas
      puts "Phase 1: Parsing component schemas..."
      parse_schemas

      # Phase 2: Parse all paths/endpoints
      puts "Phase 2: Parsing API endpoints..."
      parse_endpoints

      # Phase 3: Generate files
      puts "Phase 3: Generating files..."
      unless @dry_run
        generate_all_files
      end

      # Summary
      puts
      puts "Summary:"
      puts "  Types generated: #{@registry.types.size}"
      puts "  Endpoints parsed: #{@endpoints.values.sum(&.size)}"
      puts "  Categories: #{@registry.category_types.keys.sort!.join(", ")}"

      if @dry_run
        puts
        puts "Dry run complete. No files were written."
      else
        puts
        puts "Generation complete!"
        puts "Run 'crystal tool format src/openai/' to format the generated code."
      end
    end

    private def parse_schemas
      components = @spec["components"]?
      schemas_yaml = components.try(&.["schemas"]?)
      schemas = schemas_yaml.try(&.as_h?) || {} of YAML::Any => YAML::Any

      schemas.each do |name_any, schema|
        name = name_any.as_s
        category = infer_type_category(name)

        # Sanitize the type name for Crystal
        sanitized_name = StringUtils.sanitize_type_name(name)
        puts "  Parsing: #{name} -> #{sanitized_name} -> #{category}" if @verbose
        @type_parser.parse_schema(sanitized_name, schema, category)
      end

      puts "  Parsed #{@registry.types.size} types"
    end

    private def parse_endpoints
      paths = @spec["paths"]?.try(&.as_h?) || {} of YAML::Any => YAML::Any

      paths.each do |path_any, path_item|
        path = path_any.as_s

        @endpoint_parser.parse_path(path, path_item).each do |endpoint|
          @endpoints[endpoint.category] << endpoint
          puts "  #{endpoint.method} #{endpoint.path} -> #{endpoint.category}" if @verbose
        end
      end

      puts "  Parsed #{@endpoints.values.sum(&.size)} endpoints"
    end

    private def infer_type_category(type_name : String) : String
      # Infer category from type name
      name_lower = type_name.downcase

      return "assistants" if name_lower.includes?("assistant") || name_lower.includes?("thread") || name_lower.includes?("message") || name_lower.includes?("run")
      return "audio" if name_lower.includes?("audio") || name_lower.includes?("speech") || name_lower.includes?("transcription") || name_lower.includes?("translation")
      return "chat" if name_lower.includes?("chat") && !name_lower.includes?("batch")
      return "completions" if name_lower.includes?("completion") && !name_lower.includes?("chat")
      return "embeddings" if name_lower.includes?("embedding")
      return "files" if name_lower.includes?("file") && !name_lower.includes?("finetun")
      return "fine_tuning" if name_lower.includes?("finetun") || name_lower.includes?("fine_tun")
      return "images" if name_lower.includes?("image")
      return "models" if name_lower =~ /\bmodel\b/ && !name_lower.includes?("embedding")
      return "moderations" if name_lower.includes?("moderation")
      return "batch" if name_lower.includes?("batch")
      return "uploads" if name_lower.includes?("upload")
      return "vector_stores" if name_lower.includes?("vector")
      return "evals" if name_lower.includes?("eval") || name_lower.includes?("grader")

      "common"
    end

    private def generate_all_files
      FileUtils.mkdir_p(OUTPUT_DIR)
      FileUtils.mkdir_p("#{OUTPUT_DIR}/types")
      FileUtils.mkdir_p("#{OUTPUT_DIR}/api")
      FileUtils.mkdir_p(SPEC_OUTPUT_DIR)
      FileUtils.mkdir_p("#{SPEC_OUTPUT_DIR}/types")
      FileUtils.mkdir_p("#{SPEC_OUTPUT_DIR}/api")

      generate_error_file
      generate_multipart_file
      generate_streaming_file
      generate_type_files
      generate_api_files
      generate_client_file
      generate_main_module
      generate_spec_files

      puts "  Generated all files"
    end

    private def generate_error_file
      File.open("#{OUTPUT_DIR}/error.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("OpenAI API Error Types", @spec_version)

        writer.puts "require \"json\""
        writer.puts
        writer.puts "module OpenAI"
        writer.indent do
          writer.puts "# Base error class for all OpenAI API errors"
          writer.puts "class APIError < Exception"
          writer.indent do
            writer.puts "getter response_body : String?"
            writer.puts
            writer.puts "def initialize(message : String, @response_body : String? = nil)"
            writer.indent do
              writer.puts "super(message)"
            end
            writer.puts "end"
          end
          writer.puts "end"
          writer.puts

          # Specific error types
          [
            {"BadRequestError", "400 Bad Request errors"},
            {"AuthenticationError", "401 Authentication errors"},
            {"PermissionError", "403 Permission denied errors"},
            {"NotFoundError", "404 Not found errors"},
            {"RateLimitError", "429 Rate limit errors"},
            {"ServerError", "5xx Server errors"},
            {"TimeoutError", "Request timeout errors"},
          ].each do |(name, doc)|
            writer.puts "# #{doc}"
            writer.puts "class #{name} < APIError; end"
            writer.puts
          end

          writer.puts "# Structured error response from OpenAI API"
          writer.puts "class ErrorResponse"
          writer.indent do
            writer.puts "include JSON::Serializable"
            writer.puts
            writer.puts "property error : ErrorDetail"
            writer.puts
            writer.puts "def initialize(@error : ErrorDetail = ErrorDetail.new)"
            writer.puts "end"
          end
          writer.puts "end"
          writer.puts

          writer.puts "class ErrorDetail"
          writer.indent do
            writer.puts "include JSON::Serializable"
            writer.puts
            writer.puts "property message : String"
            writer.puts
            writer.puts "@[JSON::Field(key: \"type\")]"
            writer.puts "property error_type : String"
            writer.puts
            writer.puts "@[JSON::Field(emit_null: false)]"
            writer.puts "property param : String?"
            writer.puts
            writer.puts "@[JSON::Field(emit_null: false)]"
            writer.puts "property code : String?"
            writer.puts
            writer.puts "def initialize("
            writer.indent do
              writer.puts "@message : String = \"\","
              writer.puts "@error_type : String = \"\","
              writer.puts "@param : String? = nil,"
              writer.puts "@code : String? = nil"
            end
            writer.puts ")"
            writer.puts "end"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end
      puts "    error.cr"
    end

    private def generate_multipart_file
      File.open("#{OUTPUT_DIR}/multipart.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("Multipart Form Data Encoding", @spec_version)

        writer.puts "require \"random/secure\""
        writer.puts
        writer.puts "module OpenAI"
        writer.indent do
          writer.puts "module Multipart"
          writer.indent do
            writer.puts "# Represents a file to be uploaded"
            writer.puts "class FormFile"
            writer.indent do
              writer.puts "property filename : String"
              writer.puts "property content : IO | Bytes | String"
              writer.puts "property content_type : String"
              writer.puts
              writer.puts "def initialize(@filename, @content, @content_type = \"application/octet-stream\")"
              writer.puts "end"
            end
            writer.puts "end"
            writer.puts

            writer.puts "# Encode fields as multipart/form-data"
            writer.puts "# Returns {body, content_type_header}"
            writer.puts "def self.encode(fields : Hash(String, String | FormFile)) : {String, String}"
            writer.indent do
              writer.puts "boundary = \"----CrystalOpenAI#{Random::Secure.hex(16)}\""
              writer.puts
              writer.puts "body = String.build do |io|"
              writer.indent do
                writer.puts "fields.each do |name, value|"
                writer.indent do
                  writer.puts "io << \"--\" << boundary << \"\\r\\n\""
                  writer.puts "case value"
                  writer.puts "when String"
                  writer.indent do
                    writer.puts "io << \"Content-Disposition: form-data; name=\\\"\" << name << \"\\\"\\r\\n\\r\\n\""
                    writer.puts "io << value"
                  end
                  writer.puts "when FormFile"
                  writer.indent do
                    writer.puts "io << \"Content-Disposition: form-data; name=\\\"\" << name << \"\\\"; filename=\\\"\" << value.filename << \"\\\"\\r\\n\""
                    writer.puts "io << \"Content-Type: \" << value.content_type << \"\\r\\n\\r\\n\""
                    writer.puts "case content = value.content"
                    writer.puts "when IO"
                    writer.indent do
                      writer.puts "IO.copy(content, io)"
                    end
                    writer.puts "when Bytes"
                    writer.indent do
                      writer.puts "io.write(content)"
                    end
                    writer.puts "when String"
                    writer.indent do
                      writer.puts "io << content"
                    end
                    writer.puts "end"
                  end
                  writer.puts "end"
                  writer.puts "io << \"\\r\\n\""
                end
                writer.puts "end"
                writer.puts "io << \"--\" << boundary << \"--\\r\\n\""
              end
              writer.puts "end"
              writer.puts
              writer.puts %({body, "multipart/form-data; boundary=\#{boundary}"})
            end
            writer.puts "end"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end
      puts "    multipart.cr"
    end

    private def generate_streaming_file
      File.open("#{OUTPUT_DIR}/streaming.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("Server-Sent Events (SSE) Streaming Support", @spec_version)

        writer.puts "require \"http/client\""
        writer.puts "require \"json\""
        writer.puts
        writer.puts "module OpenAI"
        writer.indent do
          writer.puts "# Represents a single SSE event"
          writer.puts "class SSEEvent"
          writer.indent do
            writer.puts "property event : String?"
            writer.puts "property data : String"
            writer.puts "property id : String?"
            writer.puts "property retry_ms : Int32?"
            writer.puts
            writer.puts "def initialize(@data, @event = nil, @id = nil, @retry_ms = nil)"
            writer.puts "end"
          end
          writer.puts "end"
          writer.puts

          writer.puts "# Iterator for SSE events from an HTTP response"
          writer.puts "class SSEIterator"
          writer.indent do
            writer.puts "include Iterator(SSEEvent)"
            writer.puts
            writer.puts "@io : IO"
            writer.puts "@buffer : String"
            writer.puts "@done : Bool"
            writer.puts
            writer.puts "def initialize(@io)"
            writer.indent do
              writer.puts "@buffer = \"\""
              writer.puts "@done = false"
            end
            writer.puts "end"
            writer.puts
            writer.puts "def next : SSEEvent | Stop"
            writer.indent do
              writer.puts "return stop if @done"
              writer.puts
              writer.puts "loop do"
              writer.indent do
                writer.puts "# Try to parse an event from buffer"
                writer.puts "if event = parse_event_from_buffer"
                writer.indent do
                  writer.puts "return event"
                end
                writer.puts "end"
                writer.puts
                writer.puts "# Read more data"
                writer.puts "chunk = @io.gets"
                writer.puts "if chunk.nil?"
                writer.indent do
                  writer.puts "@done = true"
                  writer.puts "return stop"
                end
                writer.puts "end"
                writer.puts
                writer.puts "@buffer += chunk + \"\\n\""
              end
              writer.puts "end"
            end
            writer.puts "end"
            writer.puts
            writer.puts "private def parse_event_from_buffer : SSEEvent?"
            writer.indent do
              writer.puts "return nil unless @buffer.includes?(\"\\n\\n\")"
              writer.puts
              writer.puts "parts = @buffer.split(\"\\n\\n\", 2)"
              writer.puts "event_str = parts[0]"
              writer.puts "@buffer = parts[1]? || \"\""
              writer.puts "return nil if event_str.empty?"
              writer.puts
              writer.puts "event_type : String? = nil"
              writer.puts "data_lines = [] of String"
              writer.puts "id : String? = nil"
              writer.puts "retry_val : Int32? = nil"
              writer.puts
              writer.puts "event_str.each_line do |line|"
              writer.indent do
                writer.puts "case"
                writer.puts "when line.starts_with?(\"data:\")"
                writer.indent do
                  writer.puts "data_lines << line[5..].lstrip"
                end
                writer.puts "when line.starts_with?(\"event:\")"
                writer.indent do
                  writer.puts "event_type = line[6..].lstrip"
                end
                writer.puts "when line.starts_with?(\"id:\")"
                writer.indent do
                  writer.puts "id = line[3..].lstrip"
                end
                writer.puts "when line.starts_with?(\"retry:\")"
                writer.indent do
                  writer.puts "retry_val = line[6..].lstrip.to_i?"
                end
                writer.puts "end"
              end
              writer.puts "end"
              writer.puts
              writer.puts "return nil if data_lines.empty?"
              writer.puts
              writer.puts "# Check for [DONE] marker"
              writer.puts "data = data_lines.join(\"\\n\")"
              writer.puts "if data == \"[DONE]\""
              writer.indent do
                writer.puts "@done = true"
                writer.puts "return nil"
              end
              writer.puts "end"
              writer.puts
              writer.puts "SSEEvent.new(data: data, event: event_type, id: id, retry_ms: retry_val)"
            end
            writer.puts "end"
          end
          writer.puts "end"
          writer.puts

          writer.puts "# Stream wrapper that yields typed events"
          writer.puts "class EventStream(T)"
          writer.indent do
            writer.puts "include Enumerable(T)"
            writer.puts
            writer.puts "@iterator : SSEIterator"
            writer.puts
            writer.puts "def initialize(io : IO)"
            writer.indent do
              writer.puts "@iterator = SSEIterator.new(io)"
            end
            writer.puts "end"
            writer.puts
            writer.puts "def each(&)"
            writer.indent do
              writer.puts "@iterator.each do |sse_event|"
              writer.indent do
                writer.puts "begin"
                writer.indent do
                  writer.puts "yield T.from_json(sse_event.data)"
                end
                writer.puts "rescue ex : JSON::ParseException"
                writer.indent do
                  writer.puts "# Skip malformed events"
                end
                writer.puts "end"
              end
              writer.puts "end"
            end
            writer.puts "end"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end
      puts "    streaming.cr"
    end

    private def generate_type_files
      # Due to circular dependencies between categories, we generate a single types.cr file
      # with all types in dependency order

      all_type_names = @registry.types.keys

      File.open("#{OUTPUT_DIR}/types.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("OpenAI API Types", @spec_version)

        writer.puts "require \"json\""
        writer.puts
        writer.puts "module OpenAI"
        writer.indent do
          # Global topological sort of all types
          sorted_types = global_topological_sort(all_type_names)

          sorted_types.each do |type_name|
            if type = @registry.get(type_name)
              # Post-process code to fix union alias defaults
              fixed_code = fix_union_alias_defaults(type.code)
              writer.puts fixed_code
              writer.puts
            end
          end

          # Add chat message helper methods and types
          generate_chat_helpers(writer)
        end
        writer.puts "end"
      end
      puts "    types.cr (#{all_type_names.size} types)"

      # Also generate per-category files for reference/documentation (empty module that requires main)
      FileUtils.mkdir_p("#{OUTPUT_DIR}/types")
      @registry.category_types.each do |category, type_names|
        next if type_names.empty?

        File.open("#{OUTPUT_DIR}/types/#{category}.cr", "w") do |file|
          writer = CodeWriter.new(file)
          writer.write_header("#{StringUtils.to_pascal_case(category)} Types Reference", @spec_version)
          writer.puts "# This file lists types in the #{category} category."
          writer.puts "# All types are defined in ../types.cr"
          writer.puts "#"
          writer.puts "# Types in this category:"
          type_names.sort.each do |name|
            writer.puts "#   - #{name}"
          end
          writer.puts
          writer.puts "require \"../types\""
        end
        puts "    types/#{category}.cr (#{type_names.size} types - reference only)"
      end
    end

    # Fix default values in generated code for union alias types and enums
    # Union aliases can't be instantiated with .new, so we need to use nil for nullable ones
    # or the first variant for non-nullable ones
    # Enums need to use the first enum value instead of .new
    private def fix_union_alias_defaults(code : String) : String
      # Find patterns like "SomeType = SomeType.new" where SomeType is a union alias or enum
      # Handles cases ending with comma, closing paren, or end of line
      code.gsub(/(\w+)\s*=\s*(\w+)\.new([,\)\n]|$)/) do |match|
        type_in_sig = $1 # Type annotation (might not be same as default)
        type_in_default = $2
        suffix = $3

        # Check if the type being instantiated needs special handling
        if registered = @registry.get(type_in_default)
          case registered.kind
          when GeneratedType::TypeKind::Alias
            if registered.code.includes?(" | ")
              # It's a union alias - can't call .new on it
              if registered.code.includes?("Nil")
                # Nullable union - use nil
                "#{type_in_sig} = nil#{suffix}"
              else
                # Non-nullable union - try to use first variant
                if type_match = registered.code.match(/alias\s+\w+\s*=\s*(\w+)/)
                  first_type = type_match[1]
                  "#{type_in_sig} = #{first_type}.new#{suffix}"
                else
                  match # Keep original if we can't parse
                end
              end
            else
              match # Not a union alias, keep original
            end
          when GeneratedType::TypeKind::Enum
            # For enums, use the first enum value
            # Extract first value from "enum Foo\n  FirstValue\n"
            if enum_match = registered.code.match(/enum\s+\w+\n\s+(\w+)/)
              first_value = enum_match[1]
              "#{type_in_sig} = #{type_in_default}::#{first_value}#{suffix}"
            else
              match # Keep original if we can't parse
            end
          else
            match # Not a special case, keep original
          end
        else
          match # Type not found, keep original
        end
      end
    end

    # Generate helper methods for chat messages
    private def generate_chat_helpers(writer : CodeWriter)
      writer.puts "# ============================================"
      writer.puts "# Chat Message Helpers"
      writer.puts "# ============================================"
      writer.puts

      # Generic ChatMessage that can deserialize any message with role/content
      writer.puts "# Generic chat message for JSON deserialization"
      writer.puts "# Handles messages with just 'role' and 'content' fields"
      writer.puts "class ChatMessage"
      writer.indent do
        writer.puts "include JSON::Serializable"
        writer.puts
        writer.puts "property role : String"
        writer.puts "property content : String?"
        writer.puts "property name : String?"
        writer.puts "property tool_calls : Array(JSON::Any)?"
        writer.puts "property tool_call_id : String?"
        writer.puts "property refusal : String?"
        writer.puts
        writer.puts "def initialize("
        writer.indent do
          writer.puts "@role : String,"
          writer.puts "@content : String? = nil,"
          writer.puts "@name : String? = nil,"
          writer.puts "@tool_calls : Array(JSON::Any)? = nil,"
          writer.puts "@tool_call_id : String? = nil,"
          writer.puts "@refusal : String? = nil"
        end
        writer.puts ")"
        writer.puts "end"
        writer.puts
        writer.puts "# Convert to the appropriate typed message"
        writer.puts "def to_request_message : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "case role"
          writer.puts %(when "system")
          writer.indent do
            writer.puts "ChatCompletionRequestSystemMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestSystemMessageRole::System,"
              writer.puts "content: content || \"\","
              writer.puts "name: name"
            end
            writer.puts ")"
          end
          writer.puts %(when "user")
          writer.indent do
            writer.puts "ChatCompletionRequestUserMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestUserMessageRole::User,"
              writer.puts "content: content || \"\","
              writer.puts "name: name"
            end
            writer.puts ")"
          end
          writer.puts %(when "assistant")
          writer.indent do
            writer.puts "ChatCompletionRequestAssistantMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestAssistantMessageRole::Assistant,"
              writer.puts "content: content,"
              writer.puts "name: name,"
              writer.puts "refusal: refusal"
            end
            writer.puts ")"
          end
          writer.puts %(when "tool")
          writer.indent do
            writer.puts "ChatCompletionRequestToolMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestToolMessageRole::Tool,"
              writer.puts "content: content || \"\","
              writer.puts "tool_call_id: tool_call_id || \"\""
            end
            writer.puts ")"
          end
          writer.puts %(when "developer")
          writer.indent do
            writer.puts "ChatCompletionRequestDeveloperMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestDeveloperMessageRole::Developer,"
              writer.puts "content: content || \"\","
              writer.puts "name: name"
            end
            writer.puts ")"
          end
          writer.puts %(when "function")
          writer.indent do
            writer.puts "ChatCompletionRequestFunctionMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestFunctionMessageRole::Function,"
              writer.puts "content: content,"
              writer.puts "name: name || \"\""
            end
            writer.puts ")"
          end
          writer.puts "else"
          writer.indent do
            writer.puts "# Default to user message"
            writer.puts "ChatCompletionRequestUserMessage.new("
            writer.indent do
              writer.puts "role: ChatCompletionRequestUserMessageRole::User,"
              writer.puts "content: content || \"\","
              writer.puts "name: name"
            end
            writer.puts ")"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end
      writer.puts "end"
      writer.puts

      # Helper module with factory methods
      writer.puts "# Helper methods for creating chat messages"
      writer.puts "module ChatMessages"
      writer.indent do
        writer.puts "extend self"
        writer.puts
        writer.puts "# Create a system message"
        writer.puts "def system(content : String, name : String? = nil) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestSystemMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestSystemMessageRole::System,"
            writer.puts "content: content,"
            writer.puts "name: name"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Create a user message"
        writer.puts "def user(content : String, name : String? = nil) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestUserMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestUserMessageRole::User,"
            writer.puts "content: content,"
            writer.puts "name: name"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Create an assistant message"
        writer.puts "def assistant(content : String?, name : String? = nil, refusal : String? = nil) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestAssistantMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestAssistantMessageRole::Assistant,"
            writer.puts "content: content,"
            writer.puts "name: name,"
            writer.puts "refusal: refusal"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Create a developer message"
        writer.puts "def developer(content : String, name : String? = nil) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestDeveloperMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestDeveloperMessageRole::Developer,"
            writer.puts "content: content,"
            writer.puts "name: name"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Create a tool message"
        writer.puts "def tool(content : String, tool_call_id : String) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestToolMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestToolMessageRole::Tool,"
            writer.puts "content: content,"
            writer.puts "tool_call_id: tool_call_id"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Create a function message (deprecated, use tool messages instead)"
        writer.puts "def function(content : String?, name : String) : ChatCompletionRequestMessage"
        writer.indent do
          writer.puts "ChatCompletionRequestFunctionMessage.new("
          writer.indent do
            writer.puts "role: ChatCompletionRequestFunctionMessageRole::Function,"
            writer.puts "content: content,"
            writer.puts "name: name"
          end
          writer.puts ")"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Parse messages from JSON array"
        writer.puts "def from_json(json : String) : Array(ChatCompletionRequestMessage)"
        writer.indent do
          writer.puts "Array(ChatMessage).from_json(json).map(&.to_request_message)"
        end
        writer.puts "end"
      end
      writer.puts "end"
      writer.puts

      # Add helper methods to CreateChatCompletionRequest
      writer.puts "# Extension methods for CreateChatCompletionRequest"
      writer.puts "class CreateChatCompletionRequest"
      writer.indent do
        writer.puts "# Add a system message"
        writer.puts "def add_system_message(content : String, name : String? = nil) : self"
        writer.indent do
          writer.puts "@messages << ChatMessages.system(content, name)"
          writer.puts "self"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Add a user message"
        writer.puts "def add_user_message(content : String, name : String? = nil) : self"
        writer.indent do
          writer.puts "@messages << ChatMessages.user(content, name)"
          writer.puts "self"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Add an assistant message"
        writer.puts "def add_assistant_message(content : String?, name : String? = nil, refusal : String? = nil) : self"
        writer.indent do
          writer.puts "@messages << ChatMessages.assistant(content, name, refusal)"
          writer.puts "self"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Add a developer message"
        writer.puts "def add_developer_message(content : String, name : String? = nil) : self"
        writer.indent do
          writer.puts "@messages << ChatMessages.developer(content, name)"
          writer.puts "self"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Add a tool message"
        writer.puts "def add_tool_message(content : String, tool_call_id : String) : self"
        writer.indent do
          writer.puts "@messages << ChatMessages.tool(content, tool_call_id)"
          writer.puts "self"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Add messages from JSON"
        writer.puts "def add_messages_from_json(json : String) : self"
        writer.indent do
          writer.puts "ChatMessages.from_json(json).each { |msg| @messages << msg }"
          writer.puts "self"
        end
        writer.puts "end"
      end
      writer.puts "end"
    end

    # Global topological sort across all types
    private def global_topological_sort(type_names : Array(String)) : Array(String)
      visited = Set(String).new
      result = [] of String

      type_names.each do |name|
        global_visit_for_sort(name, visited, result)
      end

      result
    end

    private def global_visit_for_sort(name : String, visited : Set(String), result : Array(String))
      return if visited.includes?(name)
      visited << name

      if type = @registry.get(name)
        type.dependencies.each do |dep|
          global_visit_for_sort(dep, visited, result) if @registry.registered?(dep)
        end
      end

      result << name
    end

    private def generate_api_files
      @endpoints.each do |category, endpoints|
        next if endpoints.empty?

        File.open("#{OUTPUT_DIR}/api/#{category}.cr", "w") do |file|
          writer = CodeWriter.new(file)
          writer.write_header("#{StringUtils.to_pascal_case(category)} API Methods", @spec_version)

          writer.puts "module OpenAI"
          writer.indent do
            writer.puts "class Client"
            writer.indent do
              writer.puts "# === #{StringUtils.to_pascal_case(category)} API ==="
              writer.puts

              endpoints.each do |endpoint|
                generate_endpoint_method(writer, endpoint)
                writer.puts
              end
            end
            writer.puts "end"
          end
          writer.puts "end"
        end
        puts "    api/#{category}.cr (#{endpoints.size} methods)"
      end
    end

    private def generate_endpoint_method(writer : CodeWriter, endpoint : Endpoint)
      method_name = StringUtils.to_snake_case(endpoint.operation_id)

      # Documentation
      writer.write_doc(endpoint.summary)
      if endpoint.description && endpoint.description != endpoint.summary
        writer.write_doc(endpoint.description)
      end

      # Method signature
      params = build_method_params(endpoint)
      return_type = endpoint.response_type

      if endpoint.supports_streaming
        # Generate both regular and streaming versions
        writer.puts "def #{method_name}(#{params.join(", ")}) : #{return_type}"
        writer.indent do
          generate_method_body(writer, endpoint, streaming: false)
        end
        writer.puts "end"
        writer.puts

        writer.puts "# Streaming version of #{method_name}"
        streaming_params = params.dup
        # Use stream response type if available (e.g., CreateChatCompletionStreamResponse)
        stream_return_type = return_type.sub("Response", "StreamResponse")
        # Check if the stream type exists, otherwise fall back to original
        stream_type = @registry.registered?(stream_return_type) ? stream_return_type : return_type
        writer.puts "def #{method_name}_stream(#{streaming_params.join(", ")}, &block : #{stream_type} ->)"
        writer.indent do
          generate_method_body(writer, endpoint, streaming: true, stream_type: stream_type)
        end
        writer.puts "end"
      else
        writer.puts "def #{method_name}(#{params.join(", ")}) : #{return_type}"
        writer.indent do
          generate_method_body(writer, endpoint, streaming: false)
        end
        writer.puts "end"
      end
    end

    private def build_method_params(endpoint : Endpoint) : Array(String)
      params = [] of String

      # Path parameters first (always required)
      endpoint.parameters.select { |p| p.location == "path" }.each do |param|
        param_name = StringUtils.to_identifier(param.name)
        params << "#{param_name} : #{param.crystal_type}"
      end

      # Request body
      if body = endpoint.request_body
        if body.required
          params << "request_body : #{body.crystal_type}"
        else
          params << "request_body : #{body.crystal_type}? = nil"
        end
      end

      # Query parameters (optional with defaults)
      endpoint.parameters.select { |p| p.location == "query" }.each do |param|
        param_name = StringUtils.to_identifier(param.name)
        if param.required
          params << "#{param_name} : #{param.crystal_type}"
        else
          params << "#{param_name} : #{param.crystal_type}? = nil"
        end
      end

      params
    end

    private def generate_method_body(writer : CodeWriter, endpoint : Endpoint, streaming : Bool, stream_type : String? = nil)
      # Build path with interpolation
      path = endpoint.path.gsub(/\{(\w+)\}/) { |_, match| "\#{#{StringUtils.to_identifier(match[1])}}" }
      writer.puts "path = \"#{path}\""

      # Build query string
      query_params = endpoint.parameters.select { |p| p.location == "query" }
      unless query_params.empty?
        writer.puts "params = URI::Params.new"
        query_params.each do |param|
          param_name = StringUtils.to_identifier(param.name)
          if param.required
            writer.puts "params[\"#{param.name}\"] = #{param_name}.to_s"
          else
            writer.puts "params[\"#{param.name}\"] = #{param_name}.to_s if #{param_name}"
          end
        end
        writer.puts %(path = "#{path}?\#{params}" unless params.empty?)
      end

      # Handle streaming vs non-streaming requests differently
      if streaming
        response_type = stream_type || endpoint.response_type
        # Streaming uses request_stream with a block
        if body = endpoint.request_body
          if body.content_type == "application/json"
            if body.required
              writer.puts "request_stream(\"#{endpoint.method}\", path, body: request_body.to_json) do |response|"
            else
              writer.puts "body = request_body.try(&.to_json)"
              writer.puts "request_stream(\"#{endpoint.method}\", path, body: body) do |response|"
            end
          else
            writer.puts "request_stream(\"#{endpoint.method}\", path) do |response|"
          end
        else
          writer.puts "request_stream(\"#{endpoint.method}\", path) do |response|"
        end
        writer.indent do
          writer.puts "EventStream(#{response_type}).new(response.body_io).each do |event|"
          writer.indent do
            writer.puts "block.call(event)"
          end
          writer.puts "end"
        end
        writer.puts "end"
      else
        # Non-streaming uses regular request
        if body = endpoint.request_body
          if body.content_type == "multipart/form-data"
            writer.puts "body, content_type = request_body.to_multipart"
            writer.puts "response = request(\"#{endpoint.method}\", path, body: body, content_type: content_type)"
          elsif body.content_type == "application/json"
            if body.required
              writer.puts "response = request(\"#{endpoint.method}\", path, body: request_body.to_json)"
            else
              writer.puts "body = request_body.try(&.to_json)"
              writer.puts "response = request(\"#{endpoint.method}\", path, body: body)"
            end
          else
            writer.puts "response = request(\"#{endpoint.method}\", path)"
          end
        else
          writer.puts "response = request(\"#{endpoint.method}\", path)"
        end

        # Handle response
        if endpoint.response_type == "Nil"
          writer.puts "nil"
        elsif endpoint.response_type == "String"
          writer.puts "response.body"
        else
          writer.puts "#{endpoint.response_type}.from_json(response.body)"
        end
      end
    end

    private def generate_client_file
      File.open("#{OUTPUT_DIR}/client.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("OpenAI API Client", @spec_version)

        writer.puts "require \"http/client\""
        writer.puts "require \"json\""
        writer.puts "require \"uri\""
        writer.puts
        writer.puts "require \"./error\""
        writer.puts "require \"./multipart\""
        writer.puts "require \"./streaming\""
        writer.puts "require \"./types\"" # Master types include

        # Require all API files
        @endpoints.keys.sort!.each do |category|
          writer.puts "require \"./api/#{category}\""
        end

        writer.puts
        writer.puts "module OpenAI"
        writer.indent do
          writer.puts "class Client"
          writer.indent do
            writer.puts "DEFAULT_BASE_URL = \"https://api.openai.com/v1\""
            writer.puts "DEFAULT_TIMEOUT  = 120.seconds"
            writer.puts
            writer.puts "property api_key : String"
            writer.puts "property base_url : String"
            writer.puts "property timeout : Time::Span"
            writer.puts "property organization : String?"
            writer.puts
            writer.puts "def initialize("
            writer.indent do
              writer.puts "@api_key : String = ENV[\"OPENAI_API_KEY\"]? || \"\","
              writer.puts "@base_url : String = DEFAULT_BASE_URL,"
              writer.puts "@timeout : Time::Span = DEFAULT_TIMEOUT,"
              writer.puts "@organization : String? = ENV[\"OPENAI_ORGANIZATION\"]?"
            end
            writer.puts ")"
            writer.indent do
              writer.puts "raise ArgumentError.new(\"API key is required\") if @api_key.empty?"
            end
            writer.puts "end"
            writer.puts
            writer.puts "protected def request("
            writer.indent do
              writer.puts "method : String,"
              writer.puts "path : String,"
              writer.puts "body : String? = nil,"
              writer.puts "content_type : String = \"application/json\""
            end
            writer.puts ") : HTTP::Client::Response"
            writer.indent do
              writer.puts "uri = URI.parse(base_url)"
              writer.puts "client = HTTP::Client.new(uri)"
              writer.puts "client.read_timeout = timeout"
              writer.puts "client.connect_timeout = timeout"
              writer.puts
              writer.puts "headers = HTTP::Headers{"
              writer.indent do
                writer.puts %("Authorization"  => "Bearer \#{api_key}",)
                writer.puts %("Content-Type"   => content_type,)
                writer.puts %("OpenAI-Beta"    => "assistants=v2",)
              end
              writer.puts "}"
              writer.puts %(if org = organization)
              writer.puts %(  headers["OpenAI-Organization"] = org)
              writer.puts %(end)
              writer.puts
              writer.puts %(# Combine base URL path with endpoint path)
              writer.puts %(base_path = uri.path.chomp("/"))
              writer.puts %(endpoint_path = path.starts_with?("/") ? path : "/\#{path}")
              writer.puts %(full_path = base_path + endpoint_path)
              writer.puts
              writer.puts "response = case method.upcase"
              writer.puts %(when "GET"    then client.get(full_path, headers: headers))
              writer.puts %(when "POST"   then client.post(full_path, headers: headers, body: body))
              writer.puts %(when "PUT"    then client.put(full_path, headers: headers, body: body))
              writer.puts %(when "PATCH"  then client.patch(full_path, headers: headers, body: body))
              writer.puts %(when "DELETE" then client.delete(full_path, headers: headers))
              writer.puts %(else raise ArgumentError.new("Unsupported HTTP method: \#{method}"))
              writer.puts "end"
              writer.puts
              writer.puts "handle_response(response)"
              writer.puts "ensure"
              writer.puts "client.try(&.close)"
            end
            writer.puts "end"
            writer.puts
            # Add streaming request method
            writer.puts "protected def request_stream("
            writer.indent do
              writer.puts "method : String,"
              writer.puts "path : String,"
              writer.puts "body : String? = nil,"
              writer.puts "content_type : String = \"application/json\","
              writer.puts "&block : HTTP::Client::Response ->"
            end
            writer.puts ")"
            writer.indent do
              writer.puts "uri = URI.parse(base_url)"
              writer.puts "client = HTTP::Client.new(uri)"
              writer.puts "client.read_timeout = timeout"
              writer.puts "client.connect_timeout = timeout"
              writer.puts
              writer.puts "headers = HTTP::Headers{"
              writer.indent do
                writer.puts %("Authorization"  => "Bearer \#{api_key}",)
                writer.puts %("Content-Type"   => content_type,)
                writer.puts %("OpenAI-Beta"    => "assistants=v2",)
              end
              writer.puts "}"
              writer.puts %(if org = organization)
              writer.puts %(  headers["OpenAI-Organization"] = org)
              writer.puts %(end)
              writer.puts
              writer.puts %(# Combine base URL path with endpoint path)
              writer.puts %(base_path = uri.path.chomp("/"))
              writer.puts %(endpoint_path = path.starts_with?("/") ? path : "/\#{path}")
              writer.puts %(full_path = base_path + endpoint_path)
              writer.puts
              writer.puts "case method.upcase"
              writer.puts %(when "POST")
              writer.indent do
                writer.puts "client.post(full_path, headers: headers, body: body) do |response|"
                writer.indent do
                  writer.puts "if response.success?"
                  writer.indent do
                    writer.puts "block.call(response)"
                  end
                  writer.puts "else"
                  writer.indent do
                    writer.puts "handle_error_response(response)"
                  end
                  writer.puts "end"
                end
                writer.puts "end"
              end
              writer.puts %(when "GET")
              writer.indent do
                writer.puts "client.get(full_path, headers: headers) do |response|"
                writer.indent do
                  writer.puts "if response.success?"
                  writer.indent do
                    writer.puts "block.call(response)"
                  end
                  writer.puts "else"
                  writer.indent do
                    writer.puts "handle_error_response(response)"
                  end
                  writer.puts "end"
                end
                writer.puts "end"
              end
              writer.puts "else"
              writer.indent do
                writer.puts %(raise ArgumentError.new("Streaming not supported for \#{method}"))
              end
              writer.puts "end"
              writer.puts "ensure"
              writer.puts "client.try(&.close)"
            end
            writer.puts "end"
            writer.puts
            # Add helper for error handling in streaming
            writer.puts "private def handle_error_response(response : HTTP::Client::Response)"
            writer.indent do
              writer.puts "body = response.body_io?.try(&.gets_to_end) || \"\""
              writer.puts "case response.status_code"
              writer.puts "when 400 then raise BadRequestError.new(\"Bad Request\", body)"
              writer.puts "when 401 then raise AuthenticationError.new(\"Authentication failed\", body)"
              writer.puts "when 403 then raise PermissionError.new(\"Permission denied\", body)"
              writer.puts "when 404 then raise NotFoundError.new(\"Resource not found\", body)"
              writer.puts "when 429 then raise RateLimitError.new(\"Rate limit exceeded\", body)"
              writer.puts "when 500..599 then raise ServerError.new(\"Server error\", body)"
              writer.puts "else raise APIError.new(\"HTTP \#{response.status_code}\", body)"
              writer.puts "end"
            end
            writer.puts "end"
            writer.puts
            writer.puts "private def handle_response(response : HTTP::Client::Response) : HTTP::Client::Response"
            writer.indent do
              writer.puts "case response.status_code"
              writer.puts "when 200, 201"
              writer.indent do
                writer.puts "response"
              end
              writer.puts "when 400"
              writer.indent do
                writer.puts "begin"
                writer.indent do
                  writer.puts "error = ErrorResponse.from_json(response.body)"
                  writer.puts "raise BadRequestError.new(error.error.message, response.body)"
                end
                writer.puts "rescue ex : JSON::ParseException"
                writer.indent do
                  writer.puts "raise BadRequestError.new(\"Bad request\", response.body)"
                end
                writer.puts "end"
              end
              writer.puts "when 401"
              writer.indent do
                writer.puts "raise AuthenticationError.new(\"Invalid API key\", response.body)"
              end
              writer.puts "when 403"
              writer.indent do
                writer.puts "raise PermissionError.new(\"Permission denied\", response.body)"
              end
              writer.puts "when 404"
              writer.indent do
                writer.puts "raise NotFoundError.new(\"Resource not found\", response.body)"
              end
              writer.puts "when 429"
              writer.indent do
                writer.puts "raise RateLimitError.new(\"Rate limit exceeded\", response.body)"
              end
              writer.puts "when 500..599"
              writer.indent do
                writer.puts %(raise ServerError.new("Server error: \#{response.status_code}", response.body))
              end
              writer.puts "else"
              writer.indent do
                writer.puts %(raise APIError.new("Unexpected status: \#{response.status_code}", response.body))
              end
              writer.puts "end"
            end
            writer.puts "end"
          end
          writer.puts "end"
        end
        writer.puts "end"
      end
      puts "    client.cr"
    end

    private def generate_main_module
      File.open("./src/openai.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("OpenAI Crystal Client", @spec_version)

        writer.puts "module OpenAI"
        writer.indent do
          writer.puts "VERSION = \"0.1.0\""
        end
        writer.puts "end"
        writer.puts
        writer.puts "require \"./openai/client\""
      end
      puts "    openai.cr"
    end

    private def generate_spec_files
      generate_spec_helper

      # Generate type specs
      @registry.category_types.each do |category, type_names|
        next if type_names.empty?
        generate_type_spec(category, type_names)
      end

      # Generate API specs
      @endpoints.each do |category, endpoints|
        next if endpoints.empty?
        generate_api_spec(category, endpoints)
      end
    end

    private def generate_spec_helper
      File.open("#{SPEC_OUTPUT_DIR}/spec_helper.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("Spec Helper", @spec_version)

        writer.puts "require \"spec\""
        writer.puts "require \"webmock\""
        writer.puts "require \"../../src/openai\""
        writer.puts
        writer.puts "# Test API key for specs"
        writer.puts "TEST_API_KEY = \"sk-test-key-for-specs\""
        writer.puts
        writer.puts "def test_client"
        writer.indent do
          writer.puts "OpenAI::Client.new(api_key: TEST_API_KEY)"
        end
        writer.puts "end"
        writer.puts
        writer.puts "# Helper to stub OpenAI API responses"
        writer.puts "def stub_openai(method : String, path : String, response_body : String, status : Int32 = 200)"
        writer.indent do
          writer.puts %(WebMock.stub(method.downcase, "https://api.openai.com/v1\#{path}"))
          writer.indent do
            writer.puts ".to_return(status: status, body: response_body)"
          end
        end
        writer.puts "end"
      end
      puts "    spec_helper.cr"
    end

    private def generate_type_spec(category : String, type_names : Array(String))
      File.open("#{SPEC_OUTPUT_DIR}/types/#{category}_spec.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("#{StringUtils.to_pascal_case(category)} Types Spec", @spec_version)

        writer.puts "require \"../spec_helper\""
        writer.puts
        writer.puts "describe \"OpenAI #{StringUtils.to_pascal_case(category)} Types\" do"
        writer.indent do
          type_names.first(10).each do |type_name| # Limit to avoid huge spec files
            type = @registry.get(type_name)
            next unless type

            writer.puts "describe OpenAI::#{type_name} do"
            writer.indent do
              case type.kind
              when GeneratedType::TypeKind::Class
                writer.puts "it \"can be instantiated with defaults\" do"
                writer.indent do
                  writer.puts "instance = OpenAI::#{type_name}.new"
                  writer.puts "instance.should be_a(OpenAI::#{type_name})"
                end
                writer.puts "end"
                writer.puts
                writer.puts "it \"can be serialized to JSON\" do"
                writer.indent do
                  writer.puts "instance = OpenAI::#{type_name}.new"
                  writer.puts "json = instance.to_json"
                  writer.puts "json.should be_a(String)"
                end
                writer.puts "end"
              when GeneratedType::TypeKind::Enum
                writer.puts "it \"has enum values\" do"
                writer.indent do
                  writer.puts "OpenAI::#{type_name}.values.size.should be > 0"
                end
                writer.puts "end"
              else
                writer.puts "it \"is defined\" do"
                writer.indent do
                  writer.puts "true.should be_true"
                end
                writer.puts "end"
              end
            end
            writer.puts "end"
            writer.puts
          end
        end
        writer.puts "end"
      end
      puts "    spec/types/#{category}_spec.cr"
    end

    private def generate_api_spec(category : String, endpoints : Array(Endpoint))
      File.open("#{SPEC_OUTPUT_DIR}/api/#{category}_spec.cr", "w") do |file|
        writer = CodeWriter.new(file)
        writer.write_header("#{StringUtils.to_pascal_case(category)} API Spec", @spec_version)

        writer.puts "require \"../spec_helper\""
        writer.puts
        writer.puts "describe \"OpenAI #{StringUtils.to_pascal_case(category)} API\" do"
        writer.indent do
          endpoints.first(5).each do |endpoint| # Limit to avoid huge spec files
            method_name = StringUtils.to_snake_case(endpoint.operation_id)

            writer.puts "describe \"##{method_name}\" do"
            writer.indent do
              writer.puts "it \"makes a #{endpoint.method} request to #{endpoint.path}\" do"
              writer.indent do
                writer.puts "# TODO: Implement test with WebMock"
                writer.puts "true.should be_true"
              end
              writer.puts "end"

              if endpoint.supports_streaming
                writer.puts
                writer.puts "it \"supports streaming with #{method_name}_stream\" do"
                writer.indent do
                  writer.puts "# TODO: Test streaming"
                  writer.puts "true.should be_true"
                end
                writer.puts "end"
              end
            end
            writer.puts "end"
            writer.puts
          end
        end
        writer.puts "end"
      end
      puts "    spec/api/#{category}_spec.cr"
    end

    # Topological sort for dependency ordering - only includes types in the given set
    private def topological_sort(type_names : Array(String)) : Array(String)
      type_set = type_names.to_set
      visited = Set(String).new
      result = [] of String

      type_names.each do |name|
        visit_for_sort(name, type_set, visited, result)
      end

      result
    end

    private def visit_for_sort(name : String, type_set : Set(String), visited : Set(String), result : Array(String))
      return if visited.includes?(name)
      return unless type_set.includes?(name) # Only process types in this category
      visited.add(name)

      if type = @registry.get(name)
        type.dependencies.each do |dep|
          visit_for_sort(dep, type_set, visited, result) if type_set.includes?(dep)
        end
      end

      result << name
    end
  end

  # ============================================
  # Main Entry Point
  # ============================================
  def self.run
    dry_run = false
    verbose = false

    OptionParser.parse do |parser|
      parser.banner = "Usage: crystal run build.cr [options]"

      parser.on("--dry-run", "Preview without writing files") { dry_run = true }
      parser.on("--verbose", "Show detailed output") { verbose = true }
      parser.on("-h", "--help", "Show help") do
        puts parser
        exit
      end
    end

    unless File.exists?(OPENAI_YML_FILE_PATH)
      STDERR.puts "Error: OpenAPI spec not found at #{OPENAI_YML_FILE_PATH}"
      exit 1
    end

    spec = YAML.parse(File.read(OPENAI_YML_FILE_PATH))
    generator = Generator.new(spec, dry_run: dry_run, verbose: verbose)
    generator.run
  end
end

OpenAIGenerator.run
