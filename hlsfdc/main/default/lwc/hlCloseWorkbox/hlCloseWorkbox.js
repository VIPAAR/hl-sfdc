import { api } from 'lwc';
import LightningModal from 'lightning/modal';

/**
 * Initial values match helplightning-web customFieldValues.js:
 * stored workbox.fields win, then the field default, then a type default.
 * Boolean false is a real value. Hidden fields stay out of the form and are
 * sent back unchanged from storedValues.
 */
function cloneValue(value) {
  return Array.isArray(value) ? [...value] : value;
}

function normalizeStored(stored) {
  if (!stored) {
    return undefined;
  }
  const raw = stored.value;
  if (stored.fieldType === 'LIST') {
    if (stored.multiSelect !== true && Array.isArray(raw)) {
      const first = raw[0];
      if (first == null) {
        return null;
      }
      return typeof first === 'object' ? first.id : first;
    }
    if (stored.multiSelect === true && Array.isArray(raw)) {
      return raw.map((item) => (item && typeof item === 'object' ? item.id : item));
    }
    return raw;
  }
  if (stored.fieldType === 'BOOLEAN') {
    return raw === true || raw === false ? raw : undefined;
  }
  return raw;
}

function defaultFor(field) {
  if (field.defaultValue !== undefined && field.defaultValue !== null) {
    if (field.type === 'LIST' && field.multiSelect === true && Array.isArray(field.defaultValue)) {
      return field.defaultValue.map((item) => (item && typeof item === 'object' ? item.id : item));
    }
    if (field.type === 'LIST' && field.multiSelect !== true && Array.isArray(field.defaultValue) && field.defaultValue.length > 0) {
      const first = field.defaultValue[0];
      return first && typeof first === 'object' ? first.id : first;
    }
    return field.defaultValue;
  }
  if (field.type === 'BOOLEAN') {
    return false;
  }
  if (field.type === 'TEXT') {
    return '';
  }
  if (field.type === 'LIST') {
    return field.multiSelect === true ? [] : null;
  }
  return undefined;
}

function isBlocking(field) {
  if (!field.required || field.isBoolean) {
    return false;
  }
  if (field.isMultiList) {
    return !Array.isArray(field.value) || field.value.length === 0;
  }
  return field.value === null || field.value === undefined || field.value === '';
}

export default class HlCloseWorkbox extends LightningModal {
  _workboxInfo;

  @api
  get workboxInfo() {
    return this._workboxInfo;
  }
  set workboxInfo(value) {
    if (!value || !value.customFields) {
      return;
    }

    const storedValues = {};
    (value.fieldValues || []).forEach((stored) => {
      const normalized = normalizeStored(stored);
      if (stored && stored.id != null && normalized !== undefined) {
        storedValues[stored.id] = cloneValue(normalized);
      }
    });

    const customFields = [...value.customFields]
      .filter((field) => field.hidden !== true && (field.type === 'TEXT' || field.type === 'BOOLEAN' || field.type === 'LIST'))
      .sort((a, b) => (a.orderIndex || 0) - (b.orderIndex || 0))
      .map((field) => {
        let fieldValue = storedValues[field.id];
        if (fieldValue === undefined || (field.type === 'BOOLEAN' && fieldValue === null)) {
          fieldValue = defaultFor(field);
        }
        fieldValue = cloneValue(fieldValue);
        const isMultiList = field.type === 'LIST' && field.multiSelect === true;
        const selected = new Set((Array.isArray(fieldValue) ? fieldValue : []).map((item) => Number(item)));
        return {
          ...field,
          value: fieldValue,
          initialValue: cloneValue(fieldValue),
          hint: field.fieldHint || field.hint || field.description || '',
          required: field.mandatory === 'MANDATORY_ON_CREATION' || field.mandatory === 'MANDATORY_ON_CLOSE',
          isText: field.type === 'TEXT',
          isBoolean: field.type === 'BOOLEAN',
          isChecked: field.type === 'BOOLEAN' && fieldValue === true,
          isList: field.type === 'LIST' && !isMultiList,
          isMultiList,
          displayValue: !isMultiList && field.type === 'LIST' && fieldValue != null && fieldValue !== '' ? String(fieldValue) : '',
          listOptions: (field.options || []).map((option) => ({
            label: option.label,
            value: String(option.value)
          })),
          multiOptions: (field.options || []).map((option) => ({
            label: option.label,
            value: option.value,
            selected: selected.has(Number(option.value))
          }))
        };
      });

    this._workboxInfo = {
      ...value,
      storedValues,
      customFields
    };
  }

  @api
  get isSaveDisabled() {
    return this.workboxInfo?.customFields?.some((field) => isBlocking(field));
  }

  handleClose() {
    this.close();
  }

  updateField(index, changes) {
    const customFields = [...this._workboxInfo.customFields];
    customFields[index] = { ...customFields[index], ...changes };
    this._workboxInfo = { ...this._workboxInfo, customFields };
  }

  handleInputChange(event) {
    this.updateField(Number(event.target.dataset.index), {
      value: event.detail.value
    });
  }

  handleCheckChange(event) {
    this.updateField(Number(event.target.dataset.index), {
      value: event.target.checked,
      isChecked: event.target.checked
    });
  }

  handleSelectChange(event) {
    const raw = event.detail.value;
    this.updateField(Number(event.target.dataset.index), {
      value: raw ? parseInt(raw, 10) : null,
      displayValue: raw || ''
    });
  }

  handleMultiSelectChange(event) {
    const selectedOptions = [];
    event.detail.data.forEach((item) => {
      if (item.selected) {
        selectedOptions.push(item.value);
      }
    });
    const selected = new Set(selectedOptions.map((item) => Number(item)));
    const current = this._workboxInfo.customFields[event.detail.index];
    this.updateField(event.detail.index, {
      value: selectedOptions,
      multiOptions: (current.multiOptions || []).map((option) => ({
        ...option,
        selected: selected.has(Number(option.value))
      }))
    });
  }
}
