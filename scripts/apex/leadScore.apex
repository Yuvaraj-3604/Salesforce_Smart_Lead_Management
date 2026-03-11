// Anonymous Apex to test Lead Scoring
Lead testLead = new Lead(
    FirstName = 'Test',
    LastName = 'Lead',
    Company = 'Test Company',
    AnnualRevenue = 1200000,
    Status = 'Open - Not Contacted'
);
insert testLead;

Lead insertedLead = [SELECT Id, Lead_Score__c FROM Lead WHERE Id = :testLead.Id LIMIT 1];
System.debug('Lead Score: ' + insertedLead.Lead_Score__c);
