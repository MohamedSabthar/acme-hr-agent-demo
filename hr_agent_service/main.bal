import ballerina/ai;
import ballerina/http;
import ballerinax/amp;

listener ai:Listener agentChatListener = new (listenOn = check http:getDefaultListener());

service /hr\-agent on agentChatListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request)
            returns ai:ChatRespMessage|error {
        string stringResult = check hrAgent.run(request.message, sessionId = request.sessionId);
        return {message: stringResult};
    }

    resource function post decision(@http:Payload ai:DecisionMessage request) returns ai:ChatRespMessage|error {
        ai:Resume resume = {decisions: request.decisions};
        string result = check hrAgent.run(resume, request.sessionId);
        return {message: result};
    }
}

listener amp:Listener ampListener = new ();

service amp:ChatService / on ampListener {
    resource function post chat(@http:Payload amp:ChatRequest request)
            returns amp:ChatResponse|error {
        string reply = check hrAgent.run(request.message, sessionId = request.sessionId);
        return {response: reply};
    }
}

