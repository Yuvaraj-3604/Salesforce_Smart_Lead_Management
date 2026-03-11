import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getLeads from '@salesforce/apex/LeadController.getLeads';
import generateAgentInsight from '@salesforce/apex/LeadController.generateAgentInsight';

export default class LeadDashboard extends NavigationMixin(LightningElement) {
    leads;
    error;

    @wire(getLeads)
    wiredLeads({ error, data }) {
        if (data) {
            this.leads = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.leads = undefined;
        }
    }

    navigateToRecord(event) {
        const recordId = event.target.dataset.recordId;
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: {
                recordId: recordId,
                objectApiName: 'Lead',
                actionName: 'view'
            }
        });
    }

    async handleInsight(event) {
        const recordId = event.target.dataset.recordId;
        try {
            const insight = await generateAgentInsight({ leadId: recordId });
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Agent Vibe Insight',
                    message: insight,
                    variant: 'info',
                    mode: 'sticky'
                })
            );
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error generating insight',
                    message: error.body ? error.body.message : error.message,
                    variant: 'error'
                })
            );
        }
    }
}
