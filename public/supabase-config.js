(() => {
  const url = 'PASTE_PROJECT_URL';        // https://xxxx.supabase.co
  const key = 'PASTE_PUBLISHABLE_KEY';    // anon / publishable only, never secret
  window.PrimeCutSupabase = {
    url, key,
    isConfigured: () => url.startsWith('https://') && !key.startsWith('PASTE'),
    async placeOrder(body) {
      const r = await fetch(`${url}/rest/v1/rpc/place_order`, { method: 'POST', body: JSON.stringify(body),
        headers: { apikey: key, 'Content-Type': 'application/json', ...(key.startsWith('eyJ') && { Authorization: `Bearer ${key}` }) } });
      const data = await r.json();
      if (!r.ok) throw new Error(data.message || 'Could not place the order');
      return data;
    }
  };
})();
