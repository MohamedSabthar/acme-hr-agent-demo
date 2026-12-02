import ballerina/ai;
import ballerina/ai.eval;
import ballerina/test;

isolated function loadEvalsetData() returns map<[ai:ConversationThread]>|error {
    return ai:loadConversationThreads("tests/resources/evalsets/hr-agent-evals.evalset.json");
}

@test:Config {
    groups: ["evaluations"],
    minPassRate: 0.9,
    dataProvider: loadEvalsetData
}
function evaluateHrAgentToolTrajectory(ai:ConversationThread thread) returns error? {
    check eval:evaluateToolTrajectory(targetAgent = hrAgent, thread = thread);
}

isolated function loadEvalsetData1() returns map<[ai:ConversationThread]>|error {
    return ai:loadConversationThreads("tests/resources/evalsets/hr-agent-evals.evalset.json");
}

@test:Config {
    groups: ["evaluations"],
    minPassRate: 0.9,
    dataProvider: loadEvalsetData1
}
function evaluateHrAgentSemanticSimilarity(ai:ConversationThread thread) returns error? {
    check eval:evaluateSemanticSimilarity(targetAgent = hrAgent, judgeModel = openaiModelprovider, thread = thread);
}
