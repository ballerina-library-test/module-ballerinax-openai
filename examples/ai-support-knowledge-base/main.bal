import ballerina/io;
import ballerinax/openai;

configurable string openaiApiKey = ?;

type KnowledgeDocument record {
    string id;
    string title;
    string content;
    decimal[] embedding?;
};

type CustomerInquiry record {
    string id;
    string question;
    decimal[] embedding?;
};

public function main() returns error? {
    openai:ConnectionConfig config = {
        auth: {
            token: openaiApiKey
        }
    };
    
    openai:Client openaiClient = check new (config);
    
    KnowledgeDocument[] knowledgeBase = [
        {
            id: "doc1",
            title: "Password Reset Instructions",
            content: "To reset your password, click on 'Forgot Password' on the login page. Enter your email address and check your inbox for a reset link. Click the link and create a new password with at least 8 characters including uppercase, lowercase, and numbers."
        },
        {
            id: "doc2", 
            title: "Billing and Payment Issues",
            content: "If you're experiencing billing issues, first check that your payment method is valid and has sufficient funds. You can update your payment information in Account Settings. For failed payments, we'll retry automatically after 3 days. Contact support if issues persist."
        },
        {
            id: "doc3",
            title: "Account Cancellation Process", 
            content: "To cancel your account, go to Account Settings and select 'Cancel Subscription'. You can choose to cancel immediately or at the end of your billing cycle. All data will be retained for 30 days after cancellation for potential reactivation."
        }
    ];
    
    io:println("=== AI-Powered Customer Support Knowledge Base System ===\n");
    
    io:println("Step 1: Creating embeddings for knowledge base documents...");
    
    string[] documentTexts = [];
    foreach KnowledgeDocument doc in knowledgeBase {
        documentTexts.push(doc.title + ": " + doc.content);
    }
    
    openai:CreateEmbeddingRequest embeddingRequest = {
        input: documentTexts,
        model: "text-embedding-3-small",
        encodingFormat: "float"
    };
    
    openai:CreateEmbeddingResponse embeddingResponse = check openaiClient->/embeddings.post(embeddingRequest);
    
    foreach int i in 0..<knowledgeBase.length() {
        decimal[]? embeddingData = embeddingResponse.data[i].embedding;
        if embeddingData is decimal[] {
            knowledgeBase[i].embedding = embeddingData;
        }
    }
    
    io:println("✓ Created embeddings for " + knowledgeBase.length().toString() + " knowledge base documents");
    io:println("✓ Total tokens used: " + embeddingResponse.usage.totalTokens.toString() + "\n");
    
    CustomerInquiry customerQuestion = {
        id: "inquiry1",
        question: "I forgot my password and can't log into my account. How do I reset it?"
    };
    
    io:println("Step 2: Processing customer inquiry: \"" + customerQuestion.question + "\"");
    
    openai:CreateEmbeddingRequest questionEmbeddingRequest = {
        input: customerQuestion.question,
        model: "text-embedding-3-small", 
        encodingFormat: "float"
    };
    
    openai:CreateEmbeddingResponse questionEmbeddingResponse = check openaiClient->/embeddings.post(questionEmbeddingRequest);
    decimal[]? questionEmbeddingData = questionEmbeddingResponse.data[0].embedding;
    if questionEmbeddingData is decimal[] {
        customerQuestion.embedding = questionEmbeddingData;
    }
    
    io:println("✓ Created embedding for customer question\n");
    
    io:println("Step 3: Finding most relevant documentation using semantic search...");
    
    KnowledgeDocument? mostRelevantDoc = ();
    decimal highestSimilarity = -1.0;
    
    foreach KnowledgeDocument doc in knowledgeBase {
        decimal[]? docEmbedding = doc.embedding;
        decimal[]? customerEmbedding = customerQuestion.embedding;
        if docEmbedding is decimal[] && customerEmbedding is decimal[] {
            decimal similarity = calculateCosineSimilarity(customerEmbedding, docEmbedding);
            io:println("- " + doc.title + " (similarity: " + similarity.toString() + ")");
            
            if similarity > highestSimilarity {
                highestSimilarity = similarity;
                mostRelevantDoc = doc;
            }
        }
    }
    
    if mostRelevantDoc is KnowledgeDocument {
        io:println("✓ Most relevant document: " + mostRelevantDoc.title + " (score: " + highestSimilarity.toString() + ")\n");
        
        io:println("Step 4: Generating contextual response using chat completion...");
        
        openai:CreateChatCompletionRequest chatRequest = {
            model: "gpt-3.5-turbo",
            messages: [
                {
                    role: "system",
                    content: "You are a helpful customer support assistant. Use the provided documentation to answer customer questions accurately and helpfully. If the documentation doesn't contain enough information, acknowledge this and suggest contacting support."
                },
                {
                    role: "user", 
                    content: "Customer Question: " + customerQuestion.question + "\n\nRelevant Documentation:\nTitle: " + mostRelevantDoc.title + "\nContent: " + mostRelevantDoc.content + "\n\nPlease provide a helpful response to the customer based on this documentation."
                }
            ],
            temperature: 0.7,
            maxTokens: 200
        };
        
        openai:CreateChatCompletionResponse chatResponse = check openaiClient->/chat/completions.post(chatRequest);
        
        if chatResponse.choices.length() > 0 {
            string aiResponse = chatResponse.choices[0].message.content ?: "";
            
            io:println("✓ Generated AI response:\n");
            io:println("=== Customer Support Response ===");
            io:println(aiResponse);
            io:println("=== End Response ===\n");
            
            io:println("Step 5: System Summary");
            io:println("✓ Customer inquiry processed successfully");
            io:println("✓ Matched to relevant documentation: " + mostRelevantDoc.title);
            io:println("✓ AI-generated contextual response provided");
            io:println("✓ Total embedding tokens used: " + (embeddingResponse.usage.totalTokens + questionEmbeddingResponse.usage.totalTokens).toString());
            
            openai:CompletionUsage? chatUsage = chatResponse.usage;
            if chatUsage is openai:CompletionUsage {
                io:println("✓ Chat completion tokens used: " + chatUsage.totalTokens.toString());
            }
        }
    } else {
        io:println("✗ No relevant documentation found");
    }
}

function calculateCosineSimilarity(decimal[] vectorA, decimal[] vectorB) returns decimal {
    if vectorA.length() != vectorB.length() {
        return 0.0;
    }
    
    decimal dotProduct = 0.0;
    decimal normA = 0.0;
    decimal normB = 0.0;
    
    foreach int i in 0..<vectorA.length() {
        dotProduct += vectorA[i] * vectorB[i];
        normA += vectorA[i] * vectorA[i];
        normB += vectorB[i] * vectorB[i];
    }
    
    float normAFloat = <float>normA;
    float normBFloat = <float>normB;
    decimal denominator = <decimal>(normAFloat.sqrt() * normBFloat.sqrt());
    if denominator == 0.0d {
        return 0.0;
    }
    
    return dotProduct / denominator;
}