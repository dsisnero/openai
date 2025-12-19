# Examples

This directory contains example usage of the OpenAI Crystal client.

## Available Examples

### Basic Examples
- `completion.cr` - Basic chat completion examples
- `image.cr` - Image generation examples
- `deepseek.cr` - Examples using DeepSeek API (OpenAI-compatible)
- `list_models.cr` - Examples for listing and retrieving models

## Running Examples

To run an example, you need to:

1. Set the required environment variables:
   ```bash
   export OPENAI_API_KEY="your-openai-api-key"
   export DEEPSEEK_API_KEY="your-deepseek-api-key"  # For DeepSeek examples
   ```

2. Run the example:
   ```bash
   crystal run examples/completion.cr
   ```

## Example: list_models.cr

The `list_models.cr` example demonstrates how to:

1. **List OpenAI models** - Fetch all available models from OpenAI
2. **List DeepSeek models** - Fetch models from DeepSeek API
3. **Retrieve specific model details** - Get detailed information about a specific model
4. **Filter and search models** - Search for models by name or other criteria
5. **Use with other OpenAI-compatible APIs** - Pattern for using with Azure OpenAI, Anthropic (if supported), local models, etc.

### Key Features Demonstrated

- `client.list_models()` - List all available models
- `client.retrieve_model(model_id)` - Get details for a specific model
- Error handling for API errors
- Working with different API providers via `base_url` parameter
- Model filtering and searching

### Usage

```bash
# Run the list_models example
crystal run examples/list_models.cr

# Or compile and run
crystal build examples/list_models.cr
./list_models
```

### Environment Variables

- `OPENAI_API_KEY` - Required for OpenAI examples
- `DEEPSEEK_API_KEY` - Required for DeepSeek examples

## Extending to Other Providers

The library can work with any OpenAI-compatible API by setting the `base_url` parameter:

```crystal
# Azure OpenAI
client = OpenAI::Client.new(
  api_key: ENV["AZURE_OPENAI_API_KEY"],
  base_url: "https://your-resource.openai.azure.com/openai/deployments"
)

# Local models (Ollama, LM Studio, etc.)
client = OpenAI::Client.new(
  api_key: "not-needed",
  base_url: "http://localhost:11434/v1"
)

# Anthropic (if they support OpenAI-compatible endpoints)
# Note: As of now, Anthropic doesn't provide OpenAI-compatible endpoints
# client = OpenAI::Client.new(
#   api_key: ENV["ANTHROPIC_API_KEY"],
#   base_url: "https://api.anthropic.com/v1"  # Hypothetical
# )
```

## Notes

- The `list_models` endpoint may not be available on all OpenAI-compatible APIs
- Some providers may have different model naming conventions
- Always check the specific API documentation for supported endpoints