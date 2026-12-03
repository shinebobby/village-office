/* വില്ലേജ് ഓഫീസ് സേവനങ്ങൾ — ഓഫ്‌ലൈൻ സർവീസ് വർക്കർ
   പുതിയ പതിപ്പ് GitHub-ൽ ഇടുമ്പോൾ താഴെയുള്ള VERSION മാറ്റുക (ഉദാ: v2.7). */
const VERSION = 'v2.8.21';
const CACHE = 'vo-suite-' + VERSION;
const FILES = ['./', './index.html', './ml-words.txt', './manifest.webmanifest', './icon-192.png', './icon-512.png', './icon-maskable-512.png'];

self.addEventListener('install', (e) => {
  // cache:'reload' — ബ്രൗസറിലെ പഴയ കോപ്പി ഒഴിവാക്കി GitHub-ൽ നിന്ന് പുതിയത് തന്നെ എടുക്കാൻ
  e.waitUntil(caches.open(CACHE).then((c) => c.addAll(FILES.map((u) => new Request(u, { cache: 'reload' })))));
});
self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k.startsWith('vo-suite-') && k !== CACHE).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});
self.addEventListener('message', (e) => { if (e.data === 'skip') self.skipWaiting(); });
// ഇന്റർനെറ്റ് ഉണ്ടെങ്കിലും ഇല്ലെങ്കിലും ഉടനെ തുറക്കാൻ: സൂക്ഷിച്ച പതിപ്പ് ആദ്യം
self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET' || new URL(req.url).origin !== location.origin) return;
  e.respondWith(
    caches.match(req, { ignoreSearch: true }).then((hit) => {
      if (hit) return hit;
      return fetch(req).then((res) => {
        if (res.ok) { const copy = res.clone(); caches.open(CACHE).then((c) => c.put(req, copy)); }
        return res;
      }).catch(() => caches.match('./index.html'));
    })
  );
});
