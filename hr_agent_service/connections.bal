import ballerinax/ai.openai;

final openai:ModelProvider openaiModelprovider = check new (string `${openAiApiKey}`, "gpt-4o-mini-2024-07-18");
