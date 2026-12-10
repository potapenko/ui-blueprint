function readNode(options, expectedDocument) {
  'use strict';
  // The caller resolves exactly one backend node in this isolated world.
  // Arguments are data; there is no selector, eval, page callback or UI mutation.
  const fields = new Set(options.fields);
  const owns = this instanceof Element && this.ownerDocument === expectedDocument && expectedDocument === document;
  const connected = owns && this.isConnected;
  const empty = { connected, sameDocument: owns, tag: null, sensitive: true };
  if (!connected) return empty;
  const text = s => typeof s === 'string' && s.length <= options.maxChars ? s : null;
  const attr = name => Element.prototype.getAttribute.call(this, name);
  const input = this instanceof HTMLInputElement;
  const area = this instanceof HTMLTextAreaElement;
  const select = this instanceof HTMLSelectElement;
  const option = this instanceof HTMLOptionElement;
  const button = this instanceof HTMLButtonElement;
  const output = this instanceof HTMLOutputElement;
  const native = (prototype, name) => Object.getOwnPropertyDescriptor(prototype, name).get.call(this);
  const type = input ? native(HTMLInputElement.prototype, 'type') : null;
  const autocomplete = attr('autocomplete');
  const privateAutocomplete = autocomplete !== null && (autocomplete.length > 128 ||
    /(?:^|\s)(?:current-password|new-password|one-time-code|cc-number|cc-csc)(?:\s|$)/i.test(autocomplete));
  const sensitive = options.sensitive || type === 'password' || privateAutocomplete;
  const out = { connected, sameDocument: owns, tag: sensitive ? null : text(this.tagName), sensitive };
  if (!sensitive) {
    // Resolve IDREFs only to the original, explicitly selected objects. Browser
    // ID lookup confirms the endpoint; a matching string alone is not identity.
    // Rooted selection already owns the same isolated node_N properties.
    // Other scope modes supply each original object as a separate argument.
    const count = options.selectedCount ?? arguments.length - 2;
    const at = options.selectedCount === undefined
      ? index => arguments[index + 2]
      : index => arguments[2]['node_' + index];
    const endpoint = id => {
      if (!id || id.length > options.maxChars || /[\t\n\f\r ]/.test(id)) return null;
      let index = null;
      for (let i = 0; i < count; i++) {
        const node = at(i);
        if (!(node instanceof Element) || !node.isConnected || node.ownerDocument !== expectedDocument) continue;
        if (Element.prototype.getAttribute.call(node, 'id') === id) {
          if (index !== null) return null;
          index = i;
        }
      }
      return index !== null && Document.prototype.getElementById.call(expectedDocument, id) === at(index) ? index : null;
    };
    const controls = text(attr('aria-controls'));
    if (controls !== null) {
      const ids = controls.trim().split(/[\t\n\f\r ]+/);
      if (ids.length <= count) out.controls = [...new Set(ids.map(endpoint).filter(index => index !== null))];
    }
    // Explicit application declaration only. Never infer membership from ancestry,
    // labels or rectangles, and never expand the selected scope to find parts.
    const componentKey = text(attr('data-component-key'));
    const componentParts = text(attr('data-component-parts'));
    if (componentKey && componentParts && componentKey.length <= 256) {
      const ids = componentParts.trim().split(/[\t\n\f\r ]+/);
      if (ids.length <= count) {
        const members = ids.map(endpoint);
        if (members.every(index => index !== null) && new Set(members).size === members.length)
          out.component = {key:componentKey, members};
      }
    }
    // data-anchor is the explicit fixture declaration, not an ARIA synonym.
    out.declaredAnchor = endpoint(text(attr('data-anchor')));
    if (fields.has('focused') && document.activeElement === this)
      out.activeDescendant = endpoint(text(attr('aria-activedescendant')));
  }
  let readViewport = null;
  if (fields.has('layout_bounds') || fields.has('hit_region') || fields.has('visible_region')) {
    // Source facts only. Rust constructs the viewport -> document mapping.
    const viewport = () => {
      try {
        const win = expectedDocument.defaultView;
        if (!win || win !== win.top || typeof Window === 'undefined' || typeof VisualViewport === 'undefined') return null;
        const windowGet = name => {
          const descriptor = Object.getOwnPropertyDescriptor(win, name) || Object.getOwnPropertyDescriptor(Window.prototype, name);
          return descriptor && typeof descriptor.get === 'function' ? descriptor.get.call(win) : undefined;
        };
        const visual = windowGet('visualViewport');
        if (!visual) return null;
        const visualGet = name => Object.getOwnPropertyDescriptor(VisualViewport.prototype, name).get.call(visual);
        const facts = {scrollX:windowGet('scrollX'),scrollY:windowGet('scrollY'),width:windowGet('innerWidth'),height:windowGet('innerHeight'),dpr:windowGet('devicePixelRatio'),
          scale:visualGet('scale'),offsetLeft:visualGet('offsetLeft'),offsetTop:visualGet('offsetTop'),pageLeft:visualGet('pageLeft'),pageTop:visualGet('pageTop'),visualWidth:visualGet('width'),visualHeight:visualGet('height')};
        return Object.values(facts).every(Number.isFinite) ? facts : null;
      } catch (_) { return null; }
    };
    readViewport = viewport;
    // CSSOM's native layout/fragments computation is opaque browser work.
    // Empty fragment list is unavailable layout, never a fabricated zero rectangle.
    const fragments = Element.prototype.getClientRects.call(this);
    if (fragments.length > 0) {
      const before = viewport();
      const r = Element.prototype.getBoundingClientRect.call(this);
      const after = viewport();
      out.rect = { x: r.x, y: r.y, width: r.width, height: r.height, viewport:{before,after} };
    }
  }
  if (!sensitive) {
    if (fields.has('input_kind')) out.inputKind = input ? type : area ? 'textarea' : select ? 'select' : null;
    if (fields.has('value') && (input || area || select)) {
      const prototype = input ? HTMLInputElement.prototype : area ? HTMLTextAreaElement.prototype : HTMLSelectElement.prototype;
      out.value = text(native(prototype, 'value'));
    }
    if (fields.has('value') && output) {
      // output.value uses textContent: admit only constant-shape, bounded text
      // BEFORE invoking it. Rejected subtrees are not traversed or copied.
      const get = (prototype, name, node) => Object.getOwnPropertyDescriptor(prototype, name).get.call(node);
      const child = get(Node.prototype, 'firstChild', this);
      if (child === null || (get(Node.prototype, 'nodeType', child) === 3 &&
          get(Node.prototype, 'nextSibling', child) === null &&
          get(CharacterData.prototype, 'length', child) <= options.maxChars)) {
        out.value = text(native(HTMLOutputElement.prototype, 'value'));
      }
    }
    // No separate selection field exists in the canonical request. Require
    // explicit value acquisition and focus; never read a private derived length.
    if (fields.has('focused') && fields.has('value') && (input || area) &&
        typeof out.value === 'string' && document.activeElement === this) {
      try {
        if (Document.prototype.hasFocus.call(expectedDocument)) {
          const prototype = input ? HTMLInputElement.prototype : HTMLTextAreaElement.prototype;
          const start = native(prototype, 'selectionStart');
          const end = native(prototype, 'selectionEnd');
          const direction = native(prototype, 'selectionDirection');
          if (Number.isSafeInteger(start) && Number.isSafeInteger(end) &&
              start >= 0 && end >= start && end <= out.value.length &&
              ['forward', 'backward', 'none'].includes(direction)) {
            out.selection = { start, end, direction, documentFocused: true };
          }
        }
      } catch (_) {
        // Unsupported/failing native selection getters do not erase other facts.
      }
    }
    if (fields.has('placeholder') && (input || area)) {
      out.placeholder = text(native(input ? HTMLInputElement.prototype : HTMLTextAreaElement.prototype, 'placeholder'));
    }
  }
  if (fields.has('required') && (input || area || select)) out.required = native(input ? HTMLInputElement.prototype : area ? HTMLTextAreaElement.prototype : HTMLSelectElement.prototype, 'required');
  if (fields.has('readonly') && (input || area)) out.readonly = native(input ? HTMLInputElement.prototype : HTMLTextAreaElement.prototype, 'readOnly');
  if (fields.has('enabled') && (input || area || select || button || option)) out.enabled = !Element.prototype.matches.call(this, ':disabled');
  if (fields.has('checked') && input && (type === 'checkbox' || type === 'radio')) {
    if (!native(HTMLInputElement.prototype, 'indeterminate')) out.checked = native(HTMLInputElement.prototype, 'checked');
  }
  if (fields.has('selected') && option) out.selected = native(HTMLOptionElement.prototype, 'selected');
  if (fields.has('focused')) {
    out.focused = document.activeElement === this;
    out.documentFocused = Document.prototype.hasFocus.call(expectedDocument);
  }
  if (fields.has('expanded')) {
    const v = attr('aria-expanded');
    if (v === 'true' || v === 'false') out.expanded = v === 'true';
  }
  if (fields.has('invalid') && (input || area || select)) {
    const validity = native(input ? HTMLInputElement.prototype : area ? HTMLTextAreaElement.prototype : HTMLSelectElement.prototype, 'validity');
    out.invalid = !validity.valid;
  }
  // One API hit sample, not an area or an actionability/occlusion verdict.
  const sampleHit = () => {
    if (!fields.has('hit_region') || !out.rect) return;
    const r = out.rect, x = r.x + r.width / 2, y = r.y + r.height / 2;
    if (r.width > 0 && r.height > 0 && Number.isFinite(x) && Number.isFinite(y)) {
      const hit = Document.prototype.elementFromPoint.call(expectedDocument, x, y);
      // Do not read a foreign hit's identity, text, ancestors or children.
      out.hit = { x, y, matches: hit === this };
    }
  };
  sampleHit();
  if (!fields.has('visible_region') || !out.rect || typeof IntersectionObserver === 'undefined' ||
      !Number.isFinite(options.remainingMs) || options.remainingMs <= 0 ||
      expectedDocument.defaultView !== expectedDocument.defaultView.top) {
    return out;
  }
  // Single-target, single-result read. Native intersection includes known ancestor
  // clipping, NOT paint/occlusion. No page observer/callback or persistent observer.
  return new Promise(resolve => {
    let observer = null, timer = null, finished = false;
    const finish = entry => {
      if (finished) return;
      finished = true;
      if (observer) observer.disconnect();
      if (timer !== null) clearTimeout(timer);
      if (entry && entry.target === this && this.isConnected && this.ownerDocument === expectedDocument) {
        const rect = r => ({x:r.x,y:r.y,width:r.width,height:r.height});
        out.clip = {rect:rect(entry.intersectionRect),bounds:rect(entry.boundingClientRect),
          current:rect(Element.prototype.getBoundingClientRect.call(this)),
          intersects:entry.isIntersecting,ratio:entry.intersectionRatio};
        out.rect.viewport.after = readViewport();
      }
      resolve(out);
    };
    try {
      observer = new IntersectionObserver(entries => finish(entries.length === 1 ? entries[0] : null),
        {root:null,rootMargin:'0px',threshold:0});
      timer = setTimeout(() => finish(null), options.remainingMs);
      observer.observe(this);
    } catch (_) { finish(null); }
  });
}
