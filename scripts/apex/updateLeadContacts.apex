// Populate existing Leads with dummy Email and Phone so that 
// the action buttons in the Pipeline Inspection/List views become "enabled".

List<Lead> leadsToUpdate = [SELECT Id, Name, Email, Phone FROM Lead WHERE Email = null OR Phone = null LIMIT 50];
Integer counter = 1;

for(Lead l : leadsToUpdate) {
    if(l.Email == null) {
        l.Email = 'demo.lead' + counter + '@example.com';
    }
    if(l.Phone == null) {
        l.Phone = '555-019-200' + counter;
    }
    counter++;
}

update leadsToUpdate;
System.debug('Successfully updated ' + leadsToUpdate.size() + ' leads to enable Action buttons.');
