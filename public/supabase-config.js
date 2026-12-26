(() => {
  const url = 'https://gpumilakgltcfohgoeyw.supabase.co';        // https://xxxx.supabase.co
  const key = 'sb_publishable_q9IFzD20n6-tHgZn6fA-wQ_LTtos90S';    // anon / publishable only, never secret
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
