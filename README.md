
# Ballerina openai connector

[![Build](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/ci.yml/badge.svg)](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/ci.yml)
[![Trivy](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/trivy-scan.yml/badge.svg)](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/trivy-scan.yml)
[![GraalVM Check](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/build-with-bal-test-graalvm.yml/badge.svg)](https://github.com/ballerina-platform/module-ballerinax-openai/actions/workflows/build-with-bal-test-graalvm.yml)
[![GitHub Last Commit](https://img.shields.io/github/last-commit/ballerina-platform/module-ballerinax-openai.svg)](https://github.com/ballerina-platform/module-ballerinax-openai/commits/master)
[![GitHub Issues](https://img.shields.io/github/issues/ballerina-platform/ballerina-library/module/openai.svg?label=Open%20Issues)](https://github.com/ballerina-platform/ballerina-library/labels/module%openai)

## Overview

[OpenAI](https://openai.com/) is an AI research and deployment company that provides powerful artificial intelligence models and APIs for natural language processing, image generation, and other AI-powered applications.

The `ballerinax/openai` package offers APIs to connect and interact with [OpenAI API](https://platform.openai.com/docs/api-reference) endpoints, specifically based on [OpenAI API v1](https://platform.openai.com/docs/api-reference).
## Setup guide

To use the OpenAI connector, you must have access to the OpenAI API through an [OpenAI developer account](https://platform.openai.com/) and obtain an API key. If you do not have an OpenAI account, you can sign up for one [here](https://platform.openai.com/signup).

### Step 1: Create an OpenAI Account

1. Navigate to the [OpenAI platform website](https://platform.openai.com/signup) and sign up for an account or log in if you already have one.

2. Note that while account creation is free, API usage requires credits. You'll need to add a payment method and purchase credits to make API calls.

### Step 2: Generate an API Key

1. Log in to your OpenAI platform account.

2. In the left sidebar, navigate to API keys or go directly to the [API keys page](https://platform.openai.com/api-keys).

3. Click on "Create new secret key" button.

4. Optionally, provide a name for your API key to help you identify it later.

5. Click "Create secret key" and copy the generated key immediately.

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

2. Create a `openai:ConnectionConfig` and initialize the client:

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
                content: "Hello, how are you today?"
            }
        ],
        max_completion_tokens: 150,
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

The `openai` connector provides practical examples illustrating usage in various scenarios. Explore these [examples](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples), covering the following use cases:

1. [Financial assistant](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/financial-assistant) - Demonstrates how to build an AI-powered financial assistant using OpenAI services.
2. [AI performance monitoring](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-performance-monitoring) - Illustrates monitoring and analyzing AI model performance metrics.
3. [Marketing image generator](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/marketing-image-generator) - Shows how to generate marketing images using OpenAI's image generation capabilities.
4. [AI content studio](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-content-studio) - Demonstrates creating and managing AI-generated content for various purposes.
5. [Podcast content processing](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/podcast-content-processing) - Illustrates processing and analyzing podcast content using AI services.
6. [AI support knowledge base](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-support-knowledge-base) - Shows how to build an intelligent support system with AI-powered knowledge base functionality.
## Build from the source

### Setting up the prerequisites

1. Download and install Java SE Development Kit (JDK) version 21. You can download it from either of the following sources:

    * [Oracle JDK](https://www.oracle.com/java/technologies/downloads/)
    * [OpenJDK](https://adoptium.net/)

    > **Note:** After installation, remember to set the `JAVA_HOME` environment variable to the directory where JDK was installed.

2. Download and install [Ballerina Swan Lake](https://ballerina.io/).

3. Download and install [Docker](https://www.docker.com/get-started).

    > **Note**: Ensure that the Docker daemon is running before executing any tests.

4. Export Github Personal access token with read package permissions as follows,

    ```bash
    export packageUser=<Username>
    export packagePAT=<Personal access token>
    ```

### Build options

Execute the commands below to build from the source.

1. To build the package:

    ```bash
    ./gradlew clean build
    ```

2. To run the tests:

    ```bash
    ./gradlew clean test
    ```

3. To build the without the tests:

    ```bash
    ./gradlew clean build -x test
    ```

4. To run tests against different environments:

    ```bash
    ./gradlew clean test -Pgroups=<Comma separated groups/test cases>
    ```

5. To debug the package with a remote debugger:

    ```bash
    ./gradlew clean build -Pdebug=<port>
    ```

6. To debug with the Ballerina language:

    ```bash
    ./gradlew clean build -PbalJavaDebug=<port>
    ```

7. Publish the generated artifacts to the local Ballerina Central repository:

    ```bash
    ./gradlew clean build -PpublishToLocalCentral=true
    ```

8. Publish the generated artifacts to the Ballerina Central repository:

    ```bash
    ./gradlew clean build -PpublishToCentral=true
    ```

## Contribute to Ballerina

As an open-source project, Ballerina welcomes contributions from the community.

For more information, go to the [contribution guidelines](https://github.com/ballerina-platform/ballerina-lang/blob/master/CONTRIBUTING.md).

## Code of conduct

All the contributors are encouraged to read the [Ballerina Code of Conduct](https://ballerina.io/code-of-conduct).


## Useful links

* For more information go to the [`openai` package](https://central.ballerina.io/ballerinax/openai/latest).
* For example demonstrations of the usage, go to [Ballerina By Examples](https://ballerina.io/learn/by-example/).
* Chat live with us via our [Discord server](https://discord.gg/ballerinalang).
* Post all technical questions on Stack Overflow with the [#ballerina](https://stackoverflow.com/questions/tagged/ballerina) tag.
