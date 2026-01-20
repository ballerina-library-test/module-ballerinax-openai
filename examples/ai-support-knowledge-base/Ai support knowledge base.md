# AI Support Knowledge Base

This example demonstrates how to build an AI-powered customer support system that uses semantic search to find relevant documentation and generates contextual responses using OpenAI's embedding and chat completion APIs.

## Prerequisites

1. **OpenAI Setup**
   > Refer to the [OpenAI setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
openaiApiKey = "<Your OpenAI API Key>"
```

## Run the example

Execute the following command to run the example. The script will demonstrate the complete AI support workflow including document embedding, semantic search, and response generation.

```shell
bal run
```

The example will:
1. Create embeddings for knowledge base documents (password reset, billing issues, account cancellation)
2. Process a sample customer inquiry about password reset
3. Find the most relevant documentation using semantic similarity
4. Generate a contextual AI response based on the matched documentation
5. Display the complete support interaction with token usage statistics