trigger LeadTrigger on Lead (before insert, before update) {
    for(Lead l : Trigger.new){
        if(l.AnnualRevenue > 1000000){
            l.Lead_Score__c = 40;
        }
        else if(l.AnnualRevenue > 500000){
            l.Lead_Score__c = 20;
        }
        else{
            l.Lead_Score__c = 10;
        }
        
        // New Agent Vibe Logic
        if (l.Lead_Score__c >= 40 && l.Email != null && l.Phone != null) {
            l.Agent_Vibe__c = '🔥 High Vibe (Hot Prospect)';
        } else if (l.Email == null || l.Phone == null) {
            l.Agent_Vibe__c = '🥶 Ghost Vibe (Missing Tracker Data)';
        } else {
            l.Agent_Vibe__c = '🤔 Chill Vibe (Needs Nurturing)';
        }
    }
}
