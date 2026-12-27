(function () {
  const $ = (id) => document.getElementById(id);
  const all = (s) => document.querySelectorAll(s);

  // 1. Fit the phone screen: undo the old "desktop layout on phones" setup
  document.querySelector('meta[name=viewport]').content = 'width=device-width, initial-scale=1, viewport-fit=cover';
  document.documentElement.classList.remove('phone');
  if (window.tailwind && tailwind.config.theme.screens) {
    const theme = Object.assign({}, tailwind.config.theme);
    delete theme.screens;
    tailwind.config = { theme };
  }

  const css = document.createElement('style');
  css.textContent = `
    html,body{overflow-x:clip;max-width:100%}
    body{padding-bottom:calc(76px + env(safe-area-inset-bottom))}
    input,select,textarea{font-size:16px!important}
    main>div>*{min-width:0}
    #cutsList article{gap:10px;padding:12px}
    #cutsList article>div:last-child{justify-content:flex-end}
    #cutsList h4{overflow-wrap:anywhere}
    #cutsList [data-add]{flex-shrink:0}
    #cutsList [data-add]:disabled{background:#e7e5e4;color:#78716c}
    #mobileCartBtn,body>footer{display:none!important}
    body[data-view=home] #cartAside,body[data-view=cart] main>div>section,body[data-view=cart] body>section,
    body[data-view=cart]>section,body[data-view=profile]>section,body[data-view=profile]>main,
    body:not([data-view=profile]) #profileView{display:none}
    body[data-view=home] main>div>section{grid-column:1/-1}
    body[data-view=cart] #cartAside{grid-column:1/-1;width:100%;max-width:32rem;margin:auto;position:static}
    #cartItemsContainer{max-height:none}
    #toast{bottom:96px}
    #tabs{position:fixed;left:0;right:0;bottom:0;z-index:40;display:flex;justify-content:center;background:#fff;border-top:1px solid #e7e5e4;padding:6px 8px calc(6px + env(safe-area-inset-bottom))}
    #tabs button{flex:1;max-width:160px;display:flex;flex-direction:column;align-items:center;gap:2px;font-size:12px;font-weight:600;color:#78716c;padding:6px;border-radius:14px}
    #tabs button.on{color:#6D1A24;background:#f8eeee}
    #tabs svg{width:24px;height:24px;fill:none;stroke:currentColor;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
    #tabs b{position:absolute;margin:-4px 0 0 28px;background:#B48A3C;color:#18181B;border-radius:99px;font-size:11px;padding:0 6px}
    #profileView{max-width:32rem;margin:auto;padding:20px 16px}
    .card{background:#fff;border:1px solid #e7e5e4;border-radius:16px;padding:16px;margin-bottom:14px}
    .card h3{font-weight:800;margin-bottom:10px}
    .card input,.card textarea{width:100%;border:1px solid #d6d3d1;border-radius:10px;padding:10px;margin-bottom:8px}
    .btn{background:#6D1A24;color:#fff;font-weight:700;border-radius:10px;padding:10px 16px}
    .step{display:inline-flex;align-items:center;gap:8px;margin-left:8px}
    .step button{width:32px;height:32px;margin:0!important;border:1px solid #d6d3d1;border-radius:8px;font-size:18px}
  `;
  document.head.appendChild(css);

  const load = (k, d) => { try { return JSON.parse(localStorage.getItem(k)) || d; } catch (e) { return d; } };
  const store = (k, v) => { try { localStorage.setItem(k, JSON.stringify(v)); } catch (e) {} };
  const esc = (s) => String(s || '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  const say = (t) => { $('toastText').textContent = t; $('toast').style.opacity = 1; setTimeout(() => $('toast').style.opacity = 0, 1600); };

  // 2. Profile page
  const view = document.createElement('div');
  view.id = 'profileView';
  view.innerHTML = `
    <form class="card" id="pf"><h3>My details</h3>
      <input name="customer" placeholder="Name" aria-label="Name">
      <input name="phone" type="tel" placeholder="Phone / WhatsApp" aria-label="Phone">
      <input name="email" type="email" placeholder="Email (optional)" aria-label="Email">
      <textarea name="address" placeholder="Delivery address" aria-label="Address"></textarea>
      <button class="btn">Save changes</button>
      <button type="button" id="forget" style="margin-left:12px;font-weight:600">Clear my data</button></form>
    <div class="card"><h3>My orders</h3><div id="orders"></div></div>
    <form class="card" id="cf"><h3>Make a complaint</h3>
      <textarea name="message" required maxlength="2000" rows="4" placeholder="Tell us what went wrong (add your order code if you have one)" aria-label="Complaint"></textarea>
      <button class="btn">Send complaint</button></form>`;
  document.querySelector('main').after(view);

  function showProfile() {
    const p = load('cw_profile', {});
    ['customer', 'phone', 'email', 'address'].forEach(n => $('pf').elements[n].value = p[n] || '');
    $('orders').innerHTML = load('cw_orders', []).map((o, i) => `
      <div style="border-top:1px solid #eee;padding:10px 0">
        <b>${esc(o.code)}</b> · ${esc(o.date)}
        <p>${o.items.map(x => esc(x.name) + ' × ' + x.qty + ' ' + unitOf(x.id, x.name, x.qty)).join(', ')}</p>
        <p style="margin-bottom:6px">${esc(o.total)}</p>
        <button class="btn" data-re="${i}">Reorder</button></div>`).join('') || '<p>No orders yet. Your orders will show here after checkout.</p>';
  }

  // 3. Bottom tabs
  const icon = (d) => `<svg viewBox="0 0 24 24"><path d="${d}"/></svg>`;
  const tabs = document.createElement('nav');
  tabs.id = 'tabs';
  tabs.innerHTML = [
    ['home', 'Home', 'M3 11l9-8 9 8M5 10v10h5v-6h4v6h5V10'],
    ['cart', 'Cart', 'M3 4h2l2.5 12h11L21 7H6M9 20h.01M17 20h.01'],
    ['profile', 'Profile', 'M12 12a4 4 0 100-8 4 4 0 000 8zM4 21a8 8 0 0116 0']
  ].map(([v, label, d]) => `<button type="button" data-tab="${v}">${v === 'cart' ? '<b id="tabCount" hidden></b>' : ''}${icon(d)}${label}</button>`).join('');
  document.body.appendChild(tabs);

  function go(v) {
    document.body.dataset.view = v;
    all('[data-tab]').forEach(b => b.classList.toggle('on', b.dataset.tab === v));
    if (v === 'profile') showProfile();
    if (v === 'cart') fillZone();
    scrollTo(0, 0);
  }
  tabs.addEventListener('click', (e) => { const b = e.target.closest('[data-tab]'); if (b) go(b.dataset.tab); });

  // 4. Add / remove buttons in the cart
  const showAll = () => {
    $('searchCuts').value = '';
    $('searchCuts').dispatchEvent(new Event('input'));
    document.querySelector('[data-cat="All"]')?.click();
  };
  const addOne = (id) => {
    const find = () => document.querySelector(`#cutsList [data-add="${CSS.escape(id)}"]`);
    if (!find()) showAll();
    const pick = document.querySelector(`#cutsList [data-qty="${CSS.escape(id)}"]`);
    if (pick && pick.value !== '1') { pick.value = '1'; pick.dispatchEvent(new Event('change')); }
    const b = find();
    if (!b || b.disabled) return false;
    b.click();
    return true;
  };
  const qtyOf = (row) => parseInt(row.firstElementChild.textContent.split('×').pop(), 10) || 1;
  const nameOf = (row) => row.firstElementChild.textContent.replace(/\s*×\s*\d+.*$/, '').trim();

  const unitOf = (id, name, qty) => /^pkg|package/i.test(id + ' ' + name) ? (qty > 1 ? 'packs' : 'pack') : 'kg';

  function decorate() {
    let count = 0;
    all('#cartItemsContainer [data-less]').forEach(less => {
      const row = less.closest('div');
      count += qtyOf(row);
      if (row.querySelector('.step')) return;
      const step = document.createElement('span');
      step.className = 'step';
      const plus = document.createElement('button');
      plus.type = 'button';
      plus.textContent = '+';
      plus.setAttribute('aria-label', 'Add one ' + nameOf(row));
      plus.onclick = () => addOne(less.dataset.less);
      less.parentNode.appendChild(step);
      const amount = qtyOf(row) + ' ' + unitOf(less.dataset.less, nameOf(row), qtyOf(row));
      row.firstElementChild.textContent = nameOf(row) + ' × ' + amount;
      step.append(less, amount, plus);
    });
    $('tabCount').textContent = count;
    $('tabCount').hidden = !count;
  }
  new MutationObserver(decorate).observe($('cartItemsContainer'), { childList: true });

  // Items without a price cannot be added
  function guard() {
    all('#cutsList article').forEach(a => {
      const price = a.querySelector('h4').closest('div').parentNode.querySelector('p');
      if (!/₦0 |coming soon/.test(price.textContent)) return;
      price.textContent = 'Price coming soon';
      const b = a.querySelector('[data-add]');
      b.disabled = true;
      b.textContent = 'Soon';
    });
  }
  new MutationObserver(guard).observe($('cutsList'), { childList: true });
  $('cutsList').addEventListener('click', (e) => { const b = e.target.closest('[data-add]'); if (b) say('Added to your cart'); }, true);

  // 5. Remember customer details and orders
  function fillZone() {
    const z = load('cw_profile', {}).zone, s = $('zoneSelect');
    if (z && !s.value && [...s.options].some(o => o.value === z)) { s.value = z; s.dispatchEvent(new Event('change')); }
  }
  $('checkoutBtn').addEventListener('click', () => {
    const p = load('cw_profile', {}), f = $('orderForm').elements;
    ['customer', 'phone', 'email', 'address'].forEach(n => { if (!f[n].value) f[n].value = p[n] || ''; });
  });

  let pending = null;
  $('orderForm').addEventListener('submit', () => {
    const d = Object.fromEntries(new FormData($('orderForm')));
    const old = load('cw_profile', {});
    pending = {
      profile: Object.assign({}, old, d, { address: d.address || old.address, zone: $('zoneSelect').value || old.zone }),
      items: [...all('#cartItemsContainer [data-less]')].map(b => {
        const row = b.parentNode.closest('div');
        return { id: b.dataset.less, name: nameOf(row), qty: qtyOf(row) };
      })
    };
  }, true);

  new MutationObserver(() => {
    if (!$('doneDialog').open || !pending) return;
    const t = $('doneText').textContent;
    const order = { code: (t.match(/Order (\S+?)\./) || [])[1] || '', total: (t.match(/₦[\d,]+/) || [''])[0], date: new Date().toLocaleDateString('en-GB'), items: pending.items };
    store('cw_profile', pending.profile);
    store('cw_orders', [order, ...load('cw_orders', [])].slice(0, 30));
    pending = null;
  }).observe($('doneDialog'), { attributes: true, attributeFilter: ['open'] });

  view.addEventListener('click', (e) => {
    if (e.target.id === 'forget') {
      try { localStorage.removeItem('cw_profile'); localStorage.removeItem('cw_orders'); } catch (err) {}
      return showProfile();
    }
    const b = e.target.closest('[data-re]');
    if (!b) return;
    showAll();
    let missed = 0;
    load('cw_orders', [])[b.dataset.re].items.forEach(x => { for (let i = 0; i < x.qty; i++) if (!addOne(x.id)) missed++; });
    go('cart');
    if (missed) alert('Some items are not available now and were left out.');
  });

  $('pf').addEventListener('submit', (e) => {
    e.preventDefault();
    store('cw_profile', Object.assign(load('cw_profile', {}), Object.fromEntries(new FormData(e.target))));
    say('Details saved');
  });

  $('cf').addEventListener('submit', async (e) => {
    e.preventDefault();
    const form = e.target, api = window.PrimeCutSupabase, p = load('cw_profile', {});
    try {
      if (!api || !api.isConfigured()) throw new Error('not connected');
      const r = await fetch(`${api.url}/rest/v1/complaints`, {
        method: 'POST',
        headers: { apikey: api.key, 'Content-Type': 'application/json', Prefer: 'return=minimal', ...(api.key.startsWith('eyJ') && { Authorization: `Bearer ${api.key}` }) },
        body: JSON.stringify({ message: form.elements.message.value, name: p.customer || null, phone: p.phone || null })
      });
      if (!r.ok) throw new Error(r.status);
      form.reset();
      say('Complaint sent');
    } catch (err) { alert('Your complaint was not sent. Please try again.'); }
  });

  // Customer note in the cart
  const box = document.createElement('div');
  box.style.cssText = 'padding:0 24px 16px';
  box.innerHTML = '<label for="orderNote" style="display:block;font-size:14px;font-weight:700;margin-bottom:6px"></label><textarea id="orderNote" rows="2" maxlength="200" style="width:100%;border:1px solid #d6d3d1;border-radius:10px;padding:10px"></textarea>';
  $('cartItemsContainer').after(box);
  const note = $('orderNote');
  const WORDING = {
    en: ['Note for us (optional)', 'e.g. cut into small pieces, call when you arrive'],
    yo: ['Ọ̀rọ̀ fún wa (kò pọn dandan)', 'bí àpẹẹrẹ: gé e sí kékeré, pè mí tí o bá dé'],
    ig: ['Ozi maka anyị (ọ bụghị iwu)', 'dịka: bee ya obere obere, kpọọ m mgbe ị rutere'],
    ha: ['Saƙo gare mu (ba dole ba)', 'misali: a yanka ƙanana, a kira ni idan an iso']
  };
  const label = () => { const w = WORDING[$('langSwitcher').value] || WORDING.en; box.querySelector('label').textContent = w[0]; note.placeholder = w[1]; };
  $('langSwitcher').addEventListener('change', label);
  label();

  let sent = { note: '', items: [] };
  const api = window.PrimeCutSupabase;
  if (api && api.placeOrder) {
    const place = api.placeOrder.bind(api);
    api.placeOrder = (args) => {
      const n = note.value.trim();
      return place(n ? Object.assign({}, args, { p_address: (args.p_address ? args.p_address + ' | ' : '') + 'NOTE: ' + n }) : args);
    };
  }
  $('orderForm').addEventListener('submit', () => { sent = { note: note.value.trim(), items: pending.items }; }, true);

  // Add units and the note to the WhatsApp message
  const link = $('doneLink');
  new MutationObserver(() => {
    if (link.dataset.done === link.href) return;
    const url = new URL(link.href);
    let text = url.searchParams.get('text') || '';
    sent.items.forEach(x => { text = text.replace(`${x.name} x ${x.qty}\n`, `${x.name} x ${x.qty} ${unitOf(x.id, x.name, x.qty)}\n`); });
    if (sent.note) text += '\nNote: ' + sent.note;
    link.href = url.origin + url.pathname + '?text=' + encodeURIComponent(text);
    link.dataset.done = link.href;
    note.value = '';
  }).observe(link, { attributes: true, attributeFilter: ['href'] });

  // Styled pop-up instead of the browser one (which shows the web address)
  const pop = document.createElement('dialog');
  pop.style.cssText = 'margin:auto;width:86vw;max-width:340px;border:0;border-top:6px solid #6D1A24;border-radius:18px;padding:22px;background:#FAF7F2;text-align:center;box-shadow:0 20px 50px rgba(0,0,0,.3)';
  pop.innerHTML = '<p style="font-weight:700;font-size:16px;line-height:1.45;margin-bottom:14px"></p><input type="number" inputmode="numeric" min="1" style="width:100%;border:1px solid #d6d3d1;border-radius:10px;padding:10px;margin-bottom:12px;text-align:center"><button type="button" class="btn" style="width:100%">OK</button>';
  document.body.appendChild(pop);
  const [msg, input, ok] = pop.children;
  let done = null;
  ok.onclick = () => { pop.close(); const f = done; done = null; if (f) f(input.value); };

  // [English, Yoruba, Igbo, Hausa]
  const lang = () => Math.max(0, ['en', 'yo', 'ig', 'ha'].indexOf($('langSwitcher').value));
  const SAY = [
    [/^Sold out$/, ['Please choose another item. This one is finished.', 'Jọ̀wọ́ yan ẹran mìíràn. Èyí ti tán.', 'Biko họrọ ihe ọzọ. Nke a agwụla.', 'Zaɓi wani abu. Wannan ya ƙare.']],
    [/^Only (\d+) available$/, ['Please choose $1 or less.', 'Jọ̀wọ́ yan $1 tàbí kí ó dín.', 'Biko họrọ $1 ma ọ bụ nke na-erughị ya.', 'Zaɓi $1 ko ƙasa da haka.']],
    [/^Choose your delivery region first$/, ['Choose your delivery region, then tap Checkout.', 'Yan agbègbè rẹ, lẹ́yìn náà tẹ Sanwó.', 'Họrọ mpaghara gị, pịa Kwụọ ụgwọ.', 'Zaɓi yankinka, sannan ka danna Biya.']],
    [/^Choose your receipt first$/, ['Add your transfer receipt, then tap the button again.', 'Fi ìwé ẹ̀rí ìsanwó rẹ kún un, kí o tún tẹ bọ́tìnì náà.', 'Tinye akwụkwọ nnata gị, pịa bọtịnụ ahụ ọzọ.', 'Saka rasitinka, sannan ka sake danna maɓallin.']],
    [/^Receipt must be under 5 MB$/, ['Choose a receipt file smaller than 5 MB.', 'Yan fáìlì ìwé ẹ̀rí tó kéré ju 5 MB.', 'Họrọ faịlụ nnata na-erughị 5 MB.', 'Zaɓi fayil ɗin rasit ƙasa da 5 MB.']],
    [/^Enter a whole number from 1 to (\d+)$/, ['Type a whole number from 1 to $1.', 'Kọ nọ́ńbà láti 1 sí $1.', 'Dee ọnụọgụ site na 1 ruo $1.', 'Rubuta lamba daga 1 zuwa $1.']],
    [/^How many do you want\?$/, ['How many do you want?', 'Mélòó ni o fẹ́?', 'Ole ka ị chọrọ?', 'Nawa kake so?']],
    [/^Could not load current prices/, ['Refresh the page to see current prices.', 'Tún ojú ìwé náà ṣí láti rí iye owó.', 'Mepee ibe a ọzọ ka ịhụ ọnụ ahịa.', 'Sake loda shafin don ganin farashi.']],
    [/^Some items are not available/, ['Check your cart. Items that are finished were left out.', 'Ṣàyẹ̀wò ọjà rẹ. A yọ àwọn tó ti tán.', 'Lelee ihe ị họọrọ. Ewepụrụ ndị gwụrụ.', 'Duba kayanka. An cire waɗanda suka ƙare.']],
    [/complaint was not sent|fetch|Load failed|network|Upload failed|Could not attach/i, ['Check your internet and try again.', 'Ṣàyẹ̀wò íńtánẹ́ẹ̀tì rẹ kí o tún gbìyànjú.', 'Lelee ịntanetị gị, nwaa ọzọ.', 'Duba intanet ɗinka ka sake gwadawa.']]
  ];
  const phrase = (m) => {
    for (const [re, t] of SAY) { const found = String(m).match(re); if (found) return t[lang()].replace('$1', found[1]); }
    return String(m);
  };
  const open = (text, ask) => {
    msg.textContent = phrase(text);
    input.hidden = !ask;
    input.value = '';
    done = ask || null;
    if (!pop.open) pop.showModal();
  };
  window.alert = (m) => open(m);

  // "Type amount" uses the same pop-up
  $('cutsList').addEventListener('change', (e) => {
    const s = e.target;
    if (!s.dataset.qty || s.value !== 'type') return;
    e.stopPropagation();
    open('How many do you want?', (v) => {
      s.add(new Option(v, v || 1));
      s.value = v || 1;
      s.dispatchEvent(new Event('change'));
    });
  }, true);

  // Package pictures, matched by package name
  const base = 'https://i.postimg.cc/';
  const file = 'Gemini-Generated-Image-0ed78cdfcfb823ac';
  const PICS = [
    [/starter/i, base + '8c2VmNWy/' + file + '.jpg'],
    [/family/i, base + 'jjxYX8Wp/' + file + '-(1).jpg'],
    [/jumbo/i, base + 'RCkFRBvy/' + file + '-(2).jpg'],
    [/mega|event/i, base + 'kGK7Z27x/' + file + '-(3).jpg']
  ];
  function setPic(box, title) {
    const found = box && title && PICS.find(([re]) => re.test(title.textContent));
    if (!found) return;
    let img = box.querySelector('img');
    if (!img) {
      img = document.createElement('img');
      img.className = 'absolute inset-0 w-full h-full object-cover';
      img.alt = title.textContent.trim();
      img.onerror = () => img.remove();
      box.appendChild(img);
    }
    if (img.getAttribute('src') !== found[1]) img.src = found[1];
  }
  const listPics = () => all('#cutsList article').forEach(a => setPic(a.querySelector('.w-16'), a.querySelector('h4')));
  const previewPic = () => setPic($('selectedCutPreview').firstElementChild, $('selectedCutPreview').querySelector('h3'));
  new MutationObserver(listPics).observe($('cutsList'), { childList: true });
  new MutationObserver(previewPic).observe($('selectedCutPreview'), { childList: true });
  listPics();
  previewPic();

  guard();
  decorate();
  go('home');
})();
