## Overview

[OpenAI](https://openai.com/) is an AI research and deployment company that provides powerful artificial intelligence models and APIs, enabling developers to integrate advanced capabilities like natural language processing, image generation, and code completion into their applications.

The `ballerinax/openai` package offers APIs to connect and interact with [OpenAI API](https://platform.openai.com/docs/api-reference) endpoints, specifically based on [OpenAI API v1](https://platform.openai.com/docs/api-reference).
## Setup guide

To use the OpenAI connector, you must have access to the OpenAI API through an [OpenAI developer account](https://platform.openai.com/) and obtain an API key. If you do not have an OpenAI account, you can sign up for one [here](https://platform.openai.com/signup).

### Step 1: Create an OpenAI Account

1. Navigate to the [OpenAI platform website](https://platform.openai.com/signup) and sign up for an account or log in if you already have one.

2. Note that while account creation is free, you will need to add billing information and purchase credits to make API calls, as OpenAI operates on a pay-per-use model.

### Step 2: Generate an API Key

1. Log in to your OpenAI platform account.

2. Navigate to the API keys section by clicking on your profile in the top-right corner, then select "View API keys" from the dropdown menu, or go directly to the [API keys page](https://platform.openai.com/api-keys).

3. Click the "Create new secret key" button to generate a new API key.

4. Optionally, give your key a descriptive name to help you identify its purpose.

5. Copy the generated API key immediately, as it will only be shown once.

> **Tip:** You must copy and store this key somewhere safe. It won't be visible again in your account settings for security reasons.
## Quickstart

To use the `openai` connector in your Ballerina application, update the `.bal` file as follows:

### Step 1: Import the module

```ballerina
import ballerinax/openai;
```

### Step 2: Instantiate a new connector

1. Create a `Config.toml` file and configure the obtained access token:

```toml
token = "<Your_OpenAI_API_Key>"
```

2. Create an `openai:ConnectionConfig` and initialize the client:

```ballerina
configurable string token = ?;

final openai:Client openaiClient = check new({
    auth: {
        token
    }
});
```

### Step 3: Invoke the connector operation

Now, utilize the available connector operations.

#### Create a chat completion

```ballerina
public function main() returns error? {
    openai:CreateChatCompletionRequest chatRequest = {
        model: "gpt-4o",
        messages: [
            {
                role: "user",
                content: "Hello! Can you help me write a simple greeting message?"
            }
        ],
        max_completion_tokens: 100,
        temperature: 0.7
    };

    openai:CreateChatCompletionResponse response = check openaiClient->/chat/completions.post(chatRequest);
}
```

### Step 4: Run the Ballerina application

```bash
bal run
```
## Examples

The `OpenAI` connector provides practical examples illustrating usage in various scenarios. Explore these [examples](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples), covering the following use cases:

1. [Financial assistant](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/financial-assistant) - Demonstrates how to build an AI-powered financial assistant using Ballerina connector for OpenAI.
2. [AI performance monitoring](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-performance-monitoring) - Illustrates monitoring and tracking AI model performance metrics.
3. [Marketing image generator](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/marketing-image-generator) - Shows how to generate marketing images using AI capabilities.
4. [AI content studio](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-content-studio) - Demonstrates creating and managing AI-generated content workflows.
5. [Podcast content processing](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/podcast-content-processing) - Illustrates processing and analyzing podcast content using AI.
6. [AI support knowledge base](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-support-knowledge-base) - Shows how to build an intelligent support knowledge base system.