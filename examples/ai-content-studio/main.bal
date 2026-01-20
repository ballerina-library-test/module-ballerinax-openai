import ballerina/io;
import ballerinax/openai;

configurable string openaiApiKey = ?;

public function main() returns error? {
    openai:ConnectionConfig config = {
        auth: {
            token: openaiApiKey
        }
    };
    
    openai:Client openaiClient = check new (config);
    
    string productDescription = "Premium wireless headphones with noise cancellation, sleek black design, modern minimalist style";
    string marketingCopy = "Experience crystal clear sound with our premium wireless headphones. Advanced noise cancellation technology blocks out distractions while delivering rich, immersive audio. The sleek black design complements any lifestyle, making these headphones perfect for work, travel, or relaxation.";
    
    io:println("=== Content Creation Studio Workflow ===");
    io:println("");
    
    io:println("Step 1: Generating marketing image...");
    openai:CreateImageRequest imageRequest = {
        prompt: "Create a professional product photography image of " + productDescription + " on a clean white background with soft studio lighting",
        model: "dall-e-3",
        size: "1024x1024",
        responseFormat: "url",
        n: 1
    };
    
    openai:ImagesResponse imageResponse = check openaiClient->/images/generations.post(imageRequest);
    io:println("Image generated successfully!");
    openai:Image[]? imageData = imageResponse.data;
    if imageData is openai:Image[] && imageData.length() > 0 {
        string? imageUrl = imageData[0].url;
        if imageUrl is string {
            io:println("Image URL: " + imageUrl);
        } else {
            io:println("Image URL: No URL available");
        }
    }
    io:println("");
    
    io:println("Step 2: Converting marketing copy to speech...");
    openai:CreateSpeechRequest speechRequest = {
        model: "tts-1-hd",
        input: marketingCopy,
        voice: "nova",
        responseFormat: "mp3",
        speed: 1.0
    };
    
    byte[] audioData = check openaiClient->/audio/speech.post(speechRequest);
    io:println("Speech generated successfully!");
    io:println("Audio data size: " + audioData.length().toString() + " bytes");
    io:println("");
    
    io:println("Step 3: Moderating generated content...");
    
    string requestPrompt = imageRequest.prompt;
    string[] contentToModerate = [
        requestPrompt,
        marketingCopy
    ];
    
    openai:CreateModerationRequest moderationRequest = {
        input: contentToModerate,
        model: "omni-moderation-latest"
    };
    
    openai:CreateModerationResponse moderationResponse = check openaiClient->/moderations.post(moderationRequest);
    io:println("Content moderation completed!");
    
    boolean allContentSafe = true;
    foreach int i in 0..<moderationResponse.results.length() {
        io:println("Content " + (i + 1).toString() + " - Flagged: " + moderationResponse.results[i].flagged.toString());
        if moderationResponse.results[i].flagged {
            allContentSafe = false;
            io:println("  Categories flagged:");
            openai:CreateModerationResponseCategories categories = moderationResponse.results[i].categories;
            if categories.harassment == true {
                io:println("    - Harassment");
            }
            if categories["violence/graphic"] == true {
                io:println("    - Violence/Graphic");
            }
            if categories["self-harm/instructions"] == true {
                io:println("    - Self-harm instructions");
            }
            if categories["illicit/violent"] == true {
                io:println("    - Illicit/Violent");
            }
        }
    }
    
    io:println("");
    io:println("=== Workflow Summary ===");
    if allContentSafe {
        io:println("✅ All content passed moderation checks - Ready for publishing!");
        io:println("✅ Marketing image generated and available");
        io:println("✅ Voiceover audio created (" + audioData.length().toString() + " bytes)");
        io:println("✅ Brand safety guidelines met");
    } else {
        io:println("❌ Content moderation failed - Review and revise content before publishing");
    }
}