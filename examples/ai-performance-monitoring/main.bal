import ballerina/io;
import ballerina/time;
import ballerinax/openai;

configurable string apiKey = ?;

public function main() returns error? {
    openai:ConnectionConfig config = {
        auth: {
            token: apiKey
        }
    };

    openai:Client openaiClient = check new (config);

    io:println("=== AI Model Performance Monitoring System ===\n");

    // Step 1: Retrieve all organizational projects
    io:println("1. Retrieving organizational projects...");
    openai:ListProjectsQueries projectQuery = {
        includeArchived: false,
        'limit: 50
    };

    openai:ProjectListResponse projects = check openaiClient->/organization/projects(queries = projectQuery);
    io:println(string `Found ${projects.data.length()} active projects:`);
    
    string[] projectIds = [];
    foreach openai:Project project in projects.data {
        io:println(string `  - ${project.name} (ID: ${project.id})`);
        projectIds.push(project.id);
    }
    io:println("");

    // Step 2: Analyze completion usage patterns
    io:println("2. Analyzing completion usage patterns...");
    
    // Get usage data for the last 30 days
    time:Utc currentTime = time:utcNow();
    int endTime = <int>currentTime[0];
    int startTime = endTime - (30 * 24 * 3600); // 30 days ago

    openai:UsageCompletionsQueries usageQuery = {
        startTime: startTime,
        endTime: endTime,
        projectIds: projectIds,
        groupBy: ["project_id"]
    };

    openai:UsageResponse usageResponse = check openaiClient->/organization/usage/completions(queries = usageQuery);
    
    map<int> projectUsageMap = {};
    foreach openai:UsageTimeBucket bucket in usageResponse.data {
        foreach openai:UsageTimeBucketResult result in bucket.result {
            if result is openai:UsageCompletionsResult {
                string? projectIdOpt = result?.projectId;
                string projectId = projectIdOpt ?: "unknown";
                int currentUsage = projectUsageMap[projectId] ?: 0;
                map<anydata> resultMap = result.toMap();
                int numTokensTotal = <int>(resultMap["numTokensTotal"] ?: 0);
                projectUsageMap[projectId] = currentUsage + numTokensTotal;
            }
        }
    }

    io:println("Token usage by project (last 30 days):");
    foreach string projectId in projectUsageMap.keys() {
        int tokens = projectUsageMap[projectId] ?: 0;
        string projectName = getProjectName(projects.data, projectId);
        io:println(string `  - ${projectName}: ${tokens} tokens`);
    }
    io:println("");

    // Step 3: Examine cost data for optimization
    io:println("3. Analyzing cost data for resource optimization...");
    
    openai:UsageCostsQueries costQuery = {
        startTime: startTime,
        endTime: endTime,
        projectIds: projectIds,
        groupBy: ["project_id", "line_item"]
    };

    openai:UsageResponse costResponse = check openaiClient->/organization/costs(queries = costQuery);
    
    map<decimal> projectCostMap = {};
    map<map<decimal>> projectLineItemCosts = {};
    
    foreach openai:UsageTimeBucket bucket in costResponse.data {
        foreach openai:UsageTimeBucketResult result in bucket.result {
            if result is openai:CostsResult {
                string? projectIdOpt = result?.projectId;
                string? lineItemOpt = result?.lineItem;
                openai:CostsResultAmount? amountObj = result?.amount;
                
                string projectId = projectIdOpt ?: "unknown";
                string lineItem = lineItemOpt ?: "unknown";
                decimal amount = 0.0;
                
                if amountObj is openai:CostsResultAmount {
                    amount = amountObj.value ?: 0.0;
                }
                
                // Aggregate total cost per project
                decimal currentCost = projectCostMap[projectId] ?: 0.0;
                projectCostMap[projectId] = currentCost + amount;
                
                // Track costs by line item per project
                if !projectLineItemCosts.hasKey(projectId) {
                    projectLineItemCosts[projectId] = {};
                }
                decimal currentLineItemCost = projectLineItemCosts[projectId][lineItem] ?: 0.0;
                projectLineItemCosts[projectId][lineItem] = currentLineItemCost + amount;
            }
        }
    }

    io:println("Cost analysis by project (last 30 days):");
    decimal totalCost = 0.0;
    foreach string projectId in projectCostMap.keys() {
        decimal cost = projectCostMap[projectId] ?: 0.0;
        totalCost = totalCost + cost;
        string projectName = getProjectName(projects.data, projectId);
        io:println(string `  - ${projectName}: $${cost}`);
        
        // Show breakdown by line item
        map<decimal> lineItems = projectLineItemCosts[projectId] ?: {};
        foreach string lineItem in lineItems.keys() {
            decimal lineItemCost = lineItems[lineItem] ?: 0.0;
            io:println(string `    * ${lineItem}: $${lineItemCost}`);
        }
    }
    io:println(string `\nTotal organizational AI spend: $${totalCost}`);
    io:println("");

    // Step 4: Generate optimization recommendations
    io:println("4. Optimization Recommendations:");
    
    // Find highest cost projects
    string[] highCostProjects = [];
    foreach string projectId in projectCostMap.keys() {
        decimal cost = projectCostMap[projectId] ?: 0.0;
        decimal threshold = totalCost * 0.2d;
        if cost > threshold { // Projects consuming >20% of total budget
            highCostProjects.push(projectId);
        }
    }
    
    if highCostProjects.length() > 0 {
        io:println("High-cost projects requiring review:");
        foreach string projectId in highCostProjects {
            string projectName = getProjectName(projects.data, projectId);
            decimal cost = projectCostMap[projectId] ?: 0.0;
            decimal percentage = (cost / totalCost) * 100.0d;
            string percentageStr = percentage.toString();
            io:println(string `  - ${projectName}: $${cost} (${percentageStr}% of total)`);
        }
    }
    
    // Calculate cost per token efficiency
    io:println("\nCost efficiency analysis:");
    foreach string projectId in projectCostMap.keys() {
        decimal cost = projectCostMap[projectId] ?: 0.0;
        int tokens = projectUsageMap[projectId] ?: 0;
        if tokens > 0 {
            decimal tokensDecimal = <decimal>tokens;
            decimal costPerToken = cost / tokensDecimal;
            string costPerTokenStr = costPerToken.toString();
            string projectName = getProjectName(projects.data, projectId);
            io:println(string `  - ${projectName}: $${costPerTokenStr} per token`);
        }
    }
    
    io:println("\n=== Monitoring Report Complete ===");
}

function getProjectName(openai:Project[] projects, string projectId) returns string {
    foreach openai:Project project in projects {
        if project.id == projectId {
            return project.name;
        }
    }
    return string `Project ${projectId}`;
}