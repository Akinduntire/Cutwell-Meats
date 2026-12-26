const db = window.PrimeCutSupabase, demo = !db.isConfigured();
const $ = id => document.getElementById(id);
const esc = v => String(v ?? '').replace(/[&<>"']/g, c => `&#${c.charCodeAt(0)};`);
const naira = n => '₦' + Number(n || 0).toLocaleString('en-NG');
let session = JSON.parse(sessionStorage.getItem('pc_staff') || 'null'), me;

async function auth(type, body) {
  const r = await fetch(`${db.url}/auth/v1/token?grant_type=${type}`, { method: 'POST',
    headers: { apikey: db.key, 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
  if (!r.ok) throw new Error('Sign-in failed. Check your email and password.');
  session = await r.json();
  sessionStorage.setItem('pc_staff', JSON.stringify(session));
}
function signOut() { sessionStorage.removeItem('pc_staff'); location.reload(); }
async function api(path, method = 'GET', body, retry = true) {
  const r = await fetch(`${db.url}/rest/v1/${path}`, { method, body: body && JSON.stringify(body),
    headers: { apikey: db.key, Authorization: `Bearer ${session.access_token}`, 'Content-Type': 'application/json', Prefer: 'return=representation' } });
  if (r.status === 401 && retry) {
    try { await auth('refresh_token', { refresh_token: session.refresh_token }); } catch { signOut(); }
    return api(path, method, body, false);
  }
  const data = r.status === 204 ? null : await r.json();
  if (!r.ok) throw new Error(data.message || 'Request failed');
  return data;
}
const COLS = 'id,order_code,delivery_zone_name,receipt_path,paid_claimed_at,paid_verified,customer_name,customer_phone,fulfillment_mode,delivery_address,items,total,status,confirmed_by,packaged_by,dispatched_by,delivered_by,created_at';
const SAMPLE = [{ id: '1', order_code: 'PC-SAMPLE1', customer_name: 'Sample Customer', customer_phone: '0800 000 0000', fulfillment_mode: 'delivery', delivery_address: 'Sample address', items: [{ name: 'Beef steak', qty: 2 }], total: 17500, status: 'pending', created_at: new Date().toISOString() }];
const loadOrders = async () => demo ? SAMPLE : api(`orders?select=${COLS}&order=created_at.desc&limit=200`);

const orderCard = (o, action = '') => `<div class="card"><b>${esc(o.order_code)}</b> <span class="tag">${esc(o.status.replaceAll('_', ' '))}</span>
<p>${esc(o.customer_name)}, ${esc(o.customer_phone)}<br>${esc(o.fulfillment_mode)}: ${esc([o.delivery_zone_name, o.delivery_address].filter(Boolean).join(', ') || 'collect at shop')}<br>
${(o.items || []).map(i => `${esc(i.name)} × ${esc(i.qty)}`).join(', ')}<br><b>${naira(o.total)}</b></p>
<small>${['confirmed', 'packaged', 'dispatched', 'delivered'].filter(k => o[k + '_by']).map(k => `${k} by ${esc(o[k + '_by'])}`).join(' · ')}</small>${action}</div>`;

async function start(run) {
  const open = async () => {
    me = demo ? { full_name: 'Demo', role: 'Admin' } : (await api(`staff?select=full_name,role&user_id=eq.${session.user.id}`))[0];
    if (!me) throw new Error('This account has no staff role.');
    $('login').hidden = true; $('app').hidden = false;
    $('who').textContent = demo ? 'Preview with sample data. Nothing is saved.' : `${me.full_name}, ${me.role}`;
    await run();
  };
  $('login').onsubmit = async e => {
    e.preventDefault();
    try { await auth('password', { email: $('email').value, password: $('password').value }); await open(); }
    catch (err) { alert(err.message); }
  };
  if (demo || session) open().catch(err => alert(err.message));
}
