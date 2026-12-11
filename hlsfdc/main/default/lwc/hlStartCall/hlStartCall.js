import { LightningElement, api } from 'lwc';

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export default class HlStartCall extends LightningElement {
    name = '';
    email = '';
    phone = '';

    @api
    get contactName() {
        return this.name;
    }
    set contactName(value) {
        this.name = value || '';
    }

    @api
    get contactEmail() {
        return this.email;
    }
    set contactEmail(value) {
        this.email = value || '';
    }

    @api
    get contactPhone() {
        return this.phone;
    }
    set contactPhone(value) {
        this.phone = value || '';
    }

    get trimmedEmail() {
        return this.email.trim();
    }

    get sanitizedPhone() {
        return this.phone.replace(/[^+\d]/g, '');
    }

    get isEmailValid() {
        return EMAIL_PATTERN.test(this.trimmedEmail);
    }

    get isSendDisabled() {
        return !this.isEmailValid && this.sanitizedPhone === '';
    }

    handleNameChange(event) {
        this.name = event.detail.value || '';
    }

    handleEmailChange(event) {
        this.email = event.detail.value || '';
    }

    handlePhoneChange(event) {
        this.phone = event.detail.value || '';
    }

    handleSendInvite() {
        const emailInput = this.template.querySelector('[data-id="email"]');
        if (emailInput && !emailInput.reportValidity()) {
            return;
        }
        if (this.isSendDisabled) {
            return;
        }

        this.dispatchEvent(new CustomEvent('sendinvite', {
            detail: {
                name: this.name.trim(),
                email: this.trimmedEmail,
                phone: this.sanitizedPhone
            }
        }));
    }

    handleCopyLink() {
        this.dispatchEvent(new CustomEvent('copylink'));
    }
}
