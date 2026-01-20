# Marketing Image Generator

This example demonstrates how to create a marketing content assistant using OpenAI that generates creative prompts for marketing visuals and automatically creates corresponding images using DALL·E.

## Prerequisites

1. **OpenAI Setup**
   > Refer to the [OpenAI setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
token = "<Your OpenAI API Token>"

[headers]
"OpenAI-Beta" = "assistants=v2"
```

## Run the example

Execute the following command to run the example. The script will create a marketing content assistant, prompt you for a description, generate a detailed visual prompt, and create an image using DALL·E.

```shell
bal run
```

The script will:
1. Create a Marketing Content Assistant using GPT-4
2. Prompt you to enter a brief description for your marketing visual
3. Generate a detailed and vivid prompt optimized for DALL·E
4. Create an image based on the generated prompt
5. Display the image URL and list all available assistants