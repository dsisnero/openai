# Chat Types Reference
# Auto-generated from OpenAPI spec v2.3.0
# Generated at: 2025-12-15 19:39:23 UTC
# DO NOT EDIT - Changes will be overwritten by build.cr

# This file lists types in the chat category.
# All types are defined in ../types.cr
#
# Types in this category:
#   - ChatCompletionAllowedTools
#   - ChatCompletionAllowedToolsChoice
#   - ChatCompletionAllowedToolsChoiceType
#   - ChatCompletionAllowedToolsMode
#   - ChatCompletionDeleted
#   - ChatCompletionDeletedObject
#   - ChatCompletionFunctionCallOption
#   - ChatCompletionFunctions
#   - ChatCompletionList
#   - ChatCompletionListObject
#   - ChatCompletionModalities
#   - ChatCompletionNamedToolChoice
#   - ChatCompletionNamedToolChoiceCustom
#   - ChatCompletionNamedToolChoiceCustomCustom
#   - ChatCompletionNamedToolChoiceCustomType
#   - ChatCompletionNamedToolChoiceFunction
#   - ChatCompletionNamedToolChoiceType
#   - ChatCompletionRole
#   - ChatCompletionStreamOptions
#   - ChatCompletionStreamOptionsVariant1
#   - ChatCompletionStreamResponseDelta
#   - ChatCompletionStreamResponseDeltaContent
#   - ChatCompletionStreamResponseDeltaFunctionCall
#   - ChatCompletionStreamResponseDeltaRefusal
#   - ChatCompletionStreamResponseDeltaRole
#   - ChatCompletionTokenLogprob
#   - ChatCompletionTokenLogprobBytes
#   - ChatCompletionTokenLogprobTopLogprobsItem
#   - ChatCompletionTokenLogprobTopLogprobsItemBytes
#   - ChatCompletionTool
#   - ChatCompletionToolChoiceOption
#   - ChatCompletionToolChoiceOptionEnum1
#   - ChatCompletionToolType
#   - ChatModel
#   - ChatSessionChatkitConfiguration
#   - ChatSessionFileUpload
#   - ChatSessionFileUploadMaxFileSize
#   - ChatSessionFileUploadMaxFiles
#   - ChatSessionHistory
#   - ChatSessionHistoryRecentThreads
#   - ChatSessionRateLimits
#   - ChatSessionResource
#   - ChatSessionResourceObject
#   - ChatSessionStatus
#   - ChatkitConfigurationParam
#   - ChatkitWorkflow
#   - ChatkitWorkflowStateVariables
#   - ChatkitWorkflowStateVariablesVariant1
#   - ChatkitWorkflowTracing
#   - ChatkitWorkflowVersion
#   - CreateChatCompletionRequest
#   - CreateChatCompletionRequestAudio
#   - CreateChatCompletionRequestAudioFormat
#   - CreateChatCompletionRequestFunctionCall
#   - CreateChatCompletionRequestFunctionCallEnum1
#   - CreateChatCompletionRequestPrediction
#   - CreateChatCompletionRequestResponseFormat
#   - CreateChatCompletionRequestToolsItem
#   - CreateChatCompletionRequestWebSearchOptions
#   - CreateChatCompletionRequestWebSearchOptionsUserLocation
#   - CreateChatCompletionRequestWebSearchOptionsUserLocationType
#   - CreateChatCompletionResponse
#   - CreateChatCompletionResponseChoicesItem
#   - CreateChatCompletionResponseChoicesItemFinishReason
#   - CreateChatCompletionResponseChoicesItemLogprobs
#   - CreateChatCompletionResponseChoicesItemLogprobsVariant1
#   - CreateChatCompletionResponseChoicesItemLogprobsVariant1Content
#   - CreateChatCompletionResponseChoicesItemLogprobsVariant1Refusal
#   - CreateChatCompletionResponseObject
#   - CreateChatCompletionStreamResponse
#   - CreateChatCompletionStreamResponseChoicesItem
#   - CreateChatCompletionStreamResponseChoicesItemFinishReason
#   - CreateChatCompletionStreamResponseChoicesItemLogprobs
#   - CreateChatCompletionStreamResponseObject
#   - CreateChatSessionBody
#   - CustomToolChatCompletions
#   - CustomToolChatCompletionsCustom
#   - CustomToolChatCompletionsCustomFormat
#   - CustomToolChatCompletionsCustomFormatGrammarFormat
#   - CustomToolChatCompletionsCustomFormatGrammarFormatGrammar
#   - CustomToolChatCompletionsCustomFormatGrammarFormatGrammarSyntax
#   - CustomToolChatCompletionsCustomFormatGrammarFormatType
#   - CustomToolChatCompletionsCustomFormatTextFormat
#   - CustomToolChatCompletionsCustomFormatTextFormatType
#   - CustomToolChatCompletionsType
#   - FineTuneChatRequestInput
#   - FineTuneChatRequestInputMessagesItem
#   - UpdateChatCompletionRequestBody

require "../types"
