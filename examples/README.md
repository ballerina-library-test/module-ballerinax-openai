# Examples

The `openai` connector provides practical examples illustrating usage in various scenarios. Explore these [examples](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples), covering use cases like financial assistance, AI performance monitoring, and marketing image generation.

1. [Financial assistant](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/financial-assistant) - Integrate OpenAI to provide automated financial advice and assistance to users.

2. [AI performance monitoring](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-performance-monitoring) - Monitor and analyze the performance metrics of AI model interactions and responses.

3. [Marketing image generator](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/marketing-image-generator) - Generate marketing images using OpenAI's image generation capabilities for promotional content.

4. [AI content studio](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-content-studio) - Create and manage various types of content using OpenAI's text generation capabilities.

5. [Podcast content processing](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/podcast-content-processing) - Process and analyze podcast content using OpenAI for transcription and content insights.

6. [AI support knowledge base](https://github.com/ballerina-platform/module-ballerinax-openai/tree/main/examples/ai-support-knowledge-base) - Build an intelligent support system that leverages OpenAI to provide automated customer assistance.

## Prerequisites

1. Generate OpenAI credentials to authenticate the connector as described in the [Setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide).

2. For each example, create a `Config.toml` file the related configuration. Here's an example of how your `Config.toml` file should look:

    ```toml
    token = "<Access Token>"
    ```

## Running an Example

Execute the following commands to build an example from the source:

* To build an example:

    ```bash
    bal build
    ```

* To run an example:

    ```bash
    bal run
    ```