# AI Content Studio

This example demonstrates how to create a complete content creation workflow using OpenAI's API, including generating marketing images, converting text to speech, and moderating content for brand safety compliance.

## Prerequisites

1. **OpenAI Setup**
   > Refer the [OpenAI setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide) here.

2. For this example, create a `Config.toml` file with your credentials:

```toml
openaiApiKey = "<Your OpenAI API Key>"
```

## Run the Example

Execute the following command to run the example. The script will print its progress to the console.

```shell
bal run
```

The workflow will execute three main steps:
1. Generate a professional product marketing image using DALL-E 3
2. Convert marketing copy to speech using OpenAI's text-to-speech API
3. Moderate all generated content for brand safety compliance

The script will display the results of each step and provide a final summary indicating whether the content is ready for publishing or needs revision.