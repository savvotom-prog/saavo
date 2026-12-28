// Network first, so updates appear at once; cache only as an offline fallback.
self.addEventListener("fetch", e => {
  if (e.request.method !== "GET" || !e.request.url.startsWith(self.location.origin)) return;
  e.respondWith(fetch(e.request).then(res => {
    const copy = res.clone();
    caches.open("v1").then(c => c.put(e.request, copy));
    return res;
  }).catch(() => caches.match(e.request)));
});
