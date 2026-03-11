public with sharing class LeadController {
    @AuraEnabled(cacheable=true)
    public static List<Lead> getLeads() {
        return [SELECT Id, Name, Company, Status, Lead_Score__c, Agent_Vibe__c FROM Lead ORDER BY CreatedDate DESC LIMIT 50];
    }
    
    @AuraEnabled
    public static String generateAgentInsight(Id leadId) {
        Lead l = [SELECT Id, Name, Company, AnnualRevenue, Agent_Vibe__c FROM Lead WHERE Id = :leadId LIMIT 1];
        String insight = 'Agent Insight for ' + l.Name + ':\n';
        if (l.AnnualRevenue > 1000000) {
            insight += '💰 High Value Target. Focus on Enterprise features. ';
        } else {
            insight += '🚀 Growth potential. Pitch scalability. ';
        }
        if (l.Agent_Vibe__c != null && l.Agent_Vibe__c.contains('Ghost')) {
            insight += '⚠️ Priority: Missing contact details. Find their Email/Phone ASAP!';
        } else if (l.Agent_Vibe__c != null && l.Agent_Vibe__c.contains('High')) {
            insight += '🔥 Ready to close. Move to Discovery Call immediately.';
        }
        return insight;
    }
}
