import { LightningElement, api } from 'lwc';
import HlCloseWorkbox from 'c/hlCloseWorkbox';

export default class HlCloseWorkboxHost extends LightningElement {
  @api
  openModal(workboxInfo) {
    HlCloseWorkbox.open({
      size: 'medium',
      label: 'Call Ended',
      workboxInfo
    }).then(() => {
      this.dispatchEvent(new CustomEvent('closed', {
        bubbles: true,
        composed: true
      }));
    }).catch((error) => {
      console.error('HL::open call ended modal failed', error);
    });
  }
}
