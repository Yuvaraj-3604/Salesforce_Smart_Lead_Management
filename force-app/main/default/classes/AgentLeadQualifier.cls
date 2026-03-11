public with sharing class AgentLeadQualifier {
    
    @InvocableMethod(label='Get Hottest Prospect Agent Insight' description='Returns the hottest Lead to the Agent based on Revenue and Vibe.')
    public static List<String> getHottestLeadInsight() {
        List<Lead> topLeads = [SELECT Id, Name, Company, AnnualRevenue, Agent_Vibe__c FROM Lead WHERE AnnualRevenue != null ORDER BY AnnualRevenue DESC LIMIT 1];
        
        String insight = 'No leads found.';
        if (!topLeads.isEmpty()) {
            Lead top = topLeads[0];
            insight = 'Your hottest prospect is ' + top.Name + ' at ' + top.Company + '. They have an annual revenue of $' + top.AnnualRevenue + '. Their current vibe is: ' + top.Agent_Vibe__c + '.';
        }
        return new List<String>{insight};
    }
}
