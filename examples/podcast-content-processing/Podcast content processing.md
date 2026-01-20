# Podcast Content Processing

This example demonstrates how to build an AI-powered audio content management system that transcribes English podcast episodes, translates Spanish interviews to English, and uploads all processed content to a centralized file management system using OpenAI's Whisper API.

## Prerequisites

1. **OpenAI Setup**
   > Refer to the [OpenAI setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
openaiApiKey = "<Your OpenAI API Key>"
```

## Run the example

Execute the following command to run the example. The script will print its progress to the console as it processes audio content through each step.

```shell
bal run
```

The script will:
1. Transcribe an English podcast episode using Whisper
2. Translate a Spanish interview to English
3. Upload the processed transcript to OpenAI's file management system
4. Upload the translated content for centralized access
5. Display a summary of all processed content with file IDs