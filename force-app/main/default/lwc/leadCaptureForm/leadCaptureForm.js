import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LeadCaptureForm extends LightningElement {
    handleSuccess(event) {
        // Show success notification once a Lead has been inserted via the form
        const toastEvent = new ShowToastEvent({
            title: 'Success!',
            message: 'Lead Record successfully collected. ID: ' + event.detail.id,
            variant: 'success'
        });
        this.dispatchEvent(toastEvent);
        
        // Reset the form fields to be blank for the next entry
        const inputFields = this.template.querySelectorAll('lightning-input-field');
        if (inputFields) {
            inputFields.forEach(field => {
                field.reset();
            });
        }
    }
}
