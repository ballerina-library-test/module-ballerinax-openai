# Financial Assistant

This example demonstrates how to create a personal finance assistant using OpenAI's API that helps users analyze their budget, calculate savings, and receive personalized financial advice based on their income and expenses.

## Prerequisites

1. **OpenAI Setup**
   > Refer to the [OpenAI setup guide](https://central.ballerina.io/ballerinax/openai/latest#setup-guide) to obtain the necessary credentials.

2. For this example, create a `Config.toml` file with your credentials:

```toml
token = "<Your OpenAI API Token>"
```

## Run the Example

Execute the following command to run the example. The script will create a personal finance assistant and prompt you to enter your financial information for analysis.

```shell
bal run
```

The program will:
1. Create a Personal Finance Assistant using OpenAI's API
2. Prompt you to enter your monthly income
3. Ask for your monthly expenses (comma-separated values)
4. Generate a detailed budget analysis with financial advice
5. Display the assistant's recommendations for improving your financial health