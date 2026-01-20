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
    
    io:println("=== AI-Powered Audio Content Management System ===");
    io:println();
    
    byte[] englishPodcastAudio = "fake_english_podcast_audio_data".toBytes();
    byte[] spanishInterviewAudio = "fake_spanish_interview_audio_data".toBytes();
    
    io:println("Step 1: Transcribing English podcast episode...");
    openai:CreateTranscriptionRequest transcriptionRequest = {
        file: {
            fileContent: englishPodcastAudio,
            fileName: "english_podcast_ep001.mp3"
        },
        model: "whisper-1",
        responseFormat: "verbose_json",
        timestampGranularities: ["segment"]
    };
    
    openai:InlineResponse200 transcriptionResponse = check openaiClient->/audio/transcriptions.post(transcriptionRequest);
    io:println("English podcast transcribed successfully");
    io:println("Transcription text preview: " + transcriptionResponse.toString().substring(0, 100) + "...");
    io:println();
    
    io:println("Step 2: Translating Spanish interview to English...");
    openai:CreateTranslationRequest translationRequest = {
        file: {
            fileContent: spanishInterviewAudio,
            fileName: "spanish_interview_001.mp3"
        },
        model: "whisper-1",
        responseFormat: "verbose_json"
    };
    
    openai:InlineResponse2001 translationResponse = check openaiClient->/audio/translations.post(translationRequest);
    io:println("Spanish interview translated to English successfully");
    io:println("Translation response: " + translationResponse.toString());
    io:println();
    
    io:println("Step 3: Uploading English podcast transcript to content management system...");
    string transcriptContent = "This is the processed transcript from the English podcast episode covering technology trends and innovation in 2024...";
    openai:CreateFileRequest transcriptFileRequest = {
        file: {
            fileContent: transcriptContent.toBytes(),
            fileName: "english_podcast_ep001_transcript.txt"
        },
        purpose: "user_data"
    };
    
    openai:OpenAIFile transcriptFile = check openaiClient->/files.post(transcriptFileRequest);
    io:println("Transcript uploaded successfully");
    io:println("File ID: " + transcriptFile.id);
    io:println("File name: " + transcriptFile.filename);
    io:println("File size: " + transcriptFile.bytes.toString() + " bytes");
    io:println();
    
    io:println("Step 4: Uploading translated Spanish interview to content management system...");
    string translationContent = "This is the English translation of the Spanish interview discussing sustainable business practices in Latin America...";
    openai:CreateFileRequest translationFileRequest = {
        file: {
            fileContent: translationContent.toBytes(),
            fileName: "spanish_interview_001_english_translation.txt"
        },
        purpose: "user_data"
    };
    
    openai:OpenAIFile translationFile = check openaiClient->/files.post(translationFileRequest);
    io:println("Translation uploaded successfully");
    io:println("File ID: " + translationFile.id);
    io:println("File name: " + translationFile.filename);
    io:println("File size: " + translationFile.bytes.toString() + " bytes");
    io:println();
    
    io:println("=== Audio Content Management Pipeline Complete ===");
    io:println("Summary:");
    io:println("- English podcast transcribed and uploaded (ID: " + transcriptFile.id + ")");
    io:println("- Spanish interview translated to English and uploaded (ID: " + translationFile.id + ")");
    io:println("- All content now available in searchable text format for international audience");
}